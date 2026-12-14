// Swift Package Manager only (CocoaPods imports the generated VideoTrim-Swift.h).
//
// SwiftPM builds the Swift sources as their own target and does not put its
// generated -Swift.h header on the include path of VideoTrim.mm, so this header
// declares what VideoTrim.mm calls on the Swift class. Keep it in sync with the
// @objc API in ios/VideoTrim.swift:
//   * a method VideoTrim.mm calls but this header lacks fails the SwiftPM build;
//   * a method declared here that the Swift class lacks fails an assertion when
//     the module starts in a Debug build (VideoTrimCheckSwiftAPI in VideoTrim.mm).

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^VideoTrimResultBlock)(NSDictionary<NSString *, id> *result);

@protocol VideoTrimSwiftAPI <NSObject>

// editor and headless trim (instance methods)
- (void)showEditor:(NSString *)uri withConfig:(NSDictionary *)config;
- (void)closeEditor:(NSInteger)delay;
- (void)trimWithInputFile:(NSString *)inputFile
                   config:(NSDictionary *)config
               completion:(VideoTrimResultBlock)completion;

// file helpers and headless APIs (class methods)
+ (NSArray<NSString *> *)listFiles;
+ (NSInteger)cleanFiles;
+ (BOOL)deleteFile:(NSString *)uri;
+ (void)isValidFile:(NSString *)url url:(VideoTrimResultBlock)completion;
+ (void)getFrameAt:(NSString *)url options:(NSDictionary *)options completion:(VideoTrimResultBlock)completion;
+ (void)extractAudio:(NSString *)url options:(NSDictionary *)options completion:(VideoTrimResultBlock)completion;
+ (void)compress:(NSString *)url options:(NSDictionary *)options completion:(VideoTrimResultBlock)completion;
+ (void)toGif:(NSString *)url options:(NSDictionary *)options completion:(VideoTrimResultBlock)completion;
+ (void)merge:(NSArray<NSString *> *)urls options:(NSDictionary *)options completion:(VideoTrimResultBlock)completion;
+ (void)mixAudio:(NSString *)videoPath
       audioPath:(NSString *)audioPath
         options:(NSDictionary *)options
      completion:(VideoTrimResultBlock)completion;
+ (void)saveToPhoto:(NSString *)filePath completion:(VideoTrimResultBlock)completion;
+ (void)saveToDocuments:(NSString *)filePath completion:(VideoTrimResultBlock)completion;
+ (void)share:(NSString *)filePath completion:(VideoTrimResultBlock)completion;

@end

NS_ASSUME_NONNULL_END
