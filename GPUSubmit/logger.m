#import "logger.h"
#import <stdarg.h>
#import <stdio.h>
#import <fcntl.h>
#import <unistd.h>

static NSMutableString *g_buf = nil;
static NSString *g_path = nil;

NSString *log_path(void)
{
    if (g_path) return g_path;
    NSArray *dirs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    NSString *docs = dirs.count ? dirs[0] : NSTemporaryDirectory();
    g_path = [docs stringByAppendingPathComponent:@"gpusubmit.log"];
    return g_path;
}

void log_write(NSString *fmt, ...)
{
    va_list ap;
    va_start(ap, fmt);
    NSString *line = [[NSString alloc] initWithFormat:fmt arguments:ap];
    va_end(ap);
    if (!g_buf) g_buf = [NSMutableString new];
    [g_buf appendFormat:@"%@\n", line];
    NSString *path = log_path();
    int fd = open(path.fileSystemRepresentation, O_CREAT | O_APPEND | O_WRONLY, 0644);
    if (fd >= 0) {
        NSData *d = [[line stringByAppendingString:@"\n"] dataUsingEncoding:NSUTF8StringEncoding];
        write(fd, d.bytes, d.length);
        fsync(fd);
        close(fd);
    }
    [[NSFileManager defaultManager] setAttributes:@{NSFileProtectionKey: NSFileProtectionNone}
                                     ofItemAtPath:path error:NULL];
    NSLog(@"%s", line.UTF8String);
}
