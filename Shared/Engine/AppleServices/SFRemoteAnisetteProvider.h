#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/**
 Provides a persistent macOS ADI identity through the SideStore anisette v3
 protocol. The provider receives only ADI provisioning material and a random
 local UUID; Apple ID credentials and service tokens are never sent to it.
 */
@interface SFRemoteAnisetteProvider : NSObject

/**
 Prevents automatic ADI re-provisioning while an Apple authentication session
 or GS token is using the current machine identity. A fresh manual sign-in may
 unpin the identity before GrandSlam begins.
 */
@property (nonatomic, assign, getter=isIdentityPinned) BOOL identityPinned;

/**
 Drops the stored ADI identity so the next fetch provisions a new one.
 Apple turns down about half of newly provisioned identities with -29004;
 a new identity is a new coin toss.
 */
- (void)discardIdentity;

- (void)fetchAnisetteDataWithCompletion:(void (^)(NSDictionary<NSString *, NSString *> * _Nullable headers,
                                                   NSError * _Nullable error))completion;

@end

NS_ASSUME_NONNULL_END
