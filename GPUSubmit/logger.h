#pragma once
#import <Foundation/Foundation.h>

void log_write(NSString *fmt, ...);
NSString *log_path(void);
void ui_update(NSString *text);
