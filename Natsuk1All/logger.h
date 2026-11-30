#pragma once
#import <Foundation/Foundation.h>

void log_start(void);
void log_write(NSString *fmt, ...);
NSString *log_path(void);
void ui_set_view(id tv);
void ui_update(NSString *text);
void ui_append(NSString *line);
