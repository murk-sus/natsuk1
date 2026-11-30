#import "logger.h"
#import <UIKit/UIKit.h>
#import <stdarg.h>
#import <fcntl.h>
#import <unistd.h>

static UITextView *g_view = nil;
static NSMutableString *g_buf = nil;
static NSString *g_path = nil;
static int g_fd = -1;

void ui_set_view(id tv) { g_view = tv; }

NSString *log_path(void) { return g_path; }

void log_start(void)
{
    if (!g_buf) g_buf = [NSMutableString new];
    NSArray *dirs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *docs = dirs.count ? dirs[0] : NSTemporaryDirectory();
    NSString *folder = [docs stringByAppendingPathComponent:@"Natsuk1All"];
    [[NSFileManager defaultManager] createDirectoryAtPath:folder withIntermediateDirectories:YES attributes:nil error:NULL];
    [[NSFileManager defaultManager] setAttributes:@{NSFileProtectionKey: NSFileProtectionNone} ofItemAtPath:folder error:NULL];
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
    fmt.dateFormat = @"yyyyMMdd-HHmmss";
    g_path = [folder stringByAppendingPathComponent:
              [NSString stringWithFormat:@"run-%@.log", [fmt stringFromDate:[NSDate date]]]];
    g_fd = open(g_path.fileSystemRepresentation, O_CREAT | O_WRONLY | O_APPEND, 0644);
    [[NSFileManager defaultManager] setAttributes:@{NSFileProtectionKey: NSFileProtectionNone} ofItemAtPath:g_path error:NULL];
}

void log_write(NSString *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    NSString *msg = [[NSString alloc] initWithFormat:fmt arguments:ap];
    va_end(ap);
    if (!g_buf) g_buf = [NSMutableString new];
    [g_buf appendFormat:@"%@\n", msg];
    if (g_fd >= 0) {
        NSData *d = [[msg stringByAppendingString:@"\n"] dataUsingEncoding:NSUTF8StringEncoding];
        write(g_fd, d.bytes, d.length);
        fsync(g_fd);
    }
    NSLog(@"[N1] %@", msg);
    ui_append(msg);
}

void ui_update(NSString *text)
{
    dispatch_async(dispatch_get_main_queue(), ^{
        if (g_view) {
            g_view.text = text;
            NSRange r = NSMakeRange(g_view.text.length, 0);
            [g_view scrollRangeToVisible:r];
        }
    });
}

void ui_append(NSString *line)
{
    dispatch_async(dispatch_get_main_queue(), ^{
        if (!g_view) return;
        if (g_view.text.length == 0)
            g_view.text = line;
        else
            g_view.text = [g_view.text stringByAppendingFormat:@"\n%@", line];
        if (g_view.text.length > 120000)
            g_view.text = [g_view.text substringFromIndex:g_view.text.length - 100000];
        NSRange r = NSMakeRange(g_view.text.length, 0);
        [g_view scrollRangeToVisible:r];
    });
}
