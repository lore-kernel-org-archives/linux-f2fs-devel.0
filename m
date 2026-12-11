Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4E9606A32F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ljaP6bpb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=klQ6XUiq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=iXaoTXRW;
	dkim=neutral header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GvLf9xpm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:To:Message-ID:Date:In-Reply-To:References:
	MIME-Version:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xTL5B1aNFtsFhOxHnJ3Pjfb1EM3Ff4oaAHWiPJllEqI=; b=ljaP6bpbpG/pUG
	fnzbh2w8lNPjKovSrBNMdST+PrvVI/c0D+1RXIuKusQIveFrRi9JLM99kraTTuCspEbaeqld9x52w
	IX+i/77akczou4R+1jH1vPYAycMRYKy9yRWRiN62gpnYZcMmjq2o86atbxFPfbS/XI3ffN+BrgX4+
	3e0=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xc3F3-000000008EB-3K9T;
	Fri, 11 Dec 2026 16:13:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daniel.vacek@suse.com>) id 1xc3F2-000000008E5-2DzI
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 16:13:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Cc:To:Subject:Message-ID:Date:From:
 In-Reply-To:References:MIME-Version:Sender:Reply-To:Content-Transfer-Encoding
 :Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=; b=klQ6XUiqMi0QEPSfjq3r94IHuz
 nnLNZ+NqdVD0BY5Ep7XxRjWNEKP2cIiVGhvwVrGrAjwXlBH0Tk8coIMQbhWcgA8kwkBz20bRgwx9O
 hw8UHtKAQxZWEkyLYa9NxDg+3XfLP8r+CGohR85kur8qs6LjT9P4Not7zEUic+4N6JVs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
 MIME-Version:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=; b=iXaoTXRWCa3UvFW0btZqFX/vsO
 S0dvYmfAPBQV4lKChJPjqJ0j7G5vsxlpHbreQ0m1OQp6Xc9cioLR83UjoEXqAuq17NAaPXKle5LiP
 sPZhgKrVyzwne7j5YCeuyhZit9qefL6SY0jMNehajifcIPY779KgQ8hNAwGyhXIueORQ=;
Received: from mail-lf1-f52.google.com ([209.85.167.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc3F0-00000000686-3rrK
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 16:13:04 +0000
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-5c39dfe8f97so745893e87.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 08:13:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797005575; cv=none;
 d=google.com; s=arc-20260327;
 b=iUpw+9475XrC1QgbkcdtO4uMHkNAPNeLKG8Zlb8sewBec0tdmHJR2DmAQjEmYZYF7l
 si3h9j7aUbGhzAGQ0A83RNHroU4XXFNRo4G5rSnl5YyOOi78I6haUAjxHPIywB6WJymP
 RS9bRFD+3XyeO25GlGaTqKmvF5WjtBPFH6NVPBmfWXtk5ZA+QA5/mCU9UmrBRlK5GceQ
 FprHa9ue+Q//p6m3Gc8Tu7r5EztTaY8/vl3o8cQ00r75VjN0Ug+msZVqs3Q8ri9gL8fi
 p1uA17T0OIwp3iTcHakS1eOhcP/VdYFC/oBRV1cGVwtTb1auNKEZuj0hNCbaUInAHV64
 rf9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
 fh=+FCCVBpfTUUybmSwXDBFCHOJhrguncmHGJj7lHzenNc=;
 b=dC9jfDsct7YY81DZGpmpxKBgXiRsy5XhMu+6SBp5NY+dMOavHxfw4xPNR5XZnjHz2i
 6nd9DIH6LvTTZloGZQ0eXhWH0lxRU2R7Gj2E5KhheSrtXff+alFsuG6nl3lUyagzlhkE
 D0IS47XKQx/wEQJV+Eu1/Z4kqQw0xZuc6VUct4guM13mjdOx3rE3zK4A7iiV2SCJgPfQ
 7hGKSFHycgkft3zQuiOmM63wITavs3oOaf9IcewXE9J4dVpLyu9eObsNkJD0mJeYLuVJ
 UAbPXGGLsYKS0X1sv+k0nQhX0d7IONHObP3ia/uptg6IkeGxtlTYeuvrjhjZNk1dHzMv
 8OYA==; darn=lists.sourceforge.net
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1797005575; x=1797610375; darn=lists.sourceforge.net; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
 b=GvLf9xpm9JmHODa83iZFYkwwF4HfCgaaJ1gcnJCgE35YKRoWEOHdAmMCjjYF8szpTe
 kxUWXIqgSfw7K8fZzjK0oXIWpvbELeuFGQW1euHS4wUM73r6khq1NhYFWA6NWsYgiNDQ
 I4FnR2oeubIppPtEsXJhO6p+pBMn5qEPB//+xWcvxsA1d81WVGsevdwx5hOrOW5d21Uf
 oY/1MfMMzVuBYKys8PDUFQ0NjsT/vDejPIW00mVEVp7c6BLUiiJSteH1kMC4tShxaEDf
 u9396A5pAW1py91rCFyL3WHowDtR9/7GL3VrykF3y3taN/dPr1eBFVN3xwukKZ3b2SCK
 Rreg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797005575; x=1797610375;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=W7XmqOAz2agjwp1iLv5m/PZQ59NevfIQdmzVaMpJeoU=;
 b=UvGweURSVjApcJKZ6VtPP8gTCXPPgGOjTIWZaIip5/cntcsSdtj/bkyXIDs4h5QaXP
 h7x13gACEKBL+fcWkg5MZaN19i/63uLWC/C9QCIbDKPBbxWY+goWnClOxW8/0smw4Mix
 qxpv/HRimcRrZ+i8jq6dGz8BKXKjSbAoYUyBKuaiKJ1/f52noLssLCqqv9knUDxR9ii4
 rQlkVyxbq35oayq7y2go1wKaUpUendMLVn1KifF/hSILjpTCbJmAw5TexrHr1VQhO5f3
 r5muzi/l8z3ItO8gJvxc8CEchytjxf+gHx2iVrM89a+fuUHvHsRzp01LTg7zVMjWD5rK
 InXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErELPN3I1eCXyU3cWw8HJ/PQis2IaaZ1uf/8mvQPhVUGkZUV1tozxRpKq+iY6kAwGCCCk5Q4X4UOD+BrmIRnEagP@lists.sourceforge.net
X-Gm-Message-State: AB4q+uFY1RX4K4lvnbCn7vrU0OgYpxqIZWPpg3v4jk8WjnhhhX+qK6Zb
 3UohgJJCPo5I4ffBx7qEG4peCKrfyksXM5HMU3Q+adQqMctz0ctEOTK2GaMCNmUkqF9rwZMJ2QH
 yMp5GrRbVuGNHBb4d1iCAcHpYpy6wkFuEZaR53jb9v7rOIPYVl630WYI=
X-Gm-Gg: AZFdTZda2ok3IwXIc8TtFzvY6MHKPnawJPn0DbRq9haObx045oIZPsLRbYBQMWbcDfX
 nTkk7WBTUlPWbZJIEcj70vv/bG6u8PG+gqeXlQkFxdDtjSJn/VvT9xydF3tdXHgVET5zB8hI52J
 091HGrpbwKle3Nh8V5nntnMNeN1B+oRS+HI9/BerrzBmZVITOhwN34Umj85n5lk4r7shpcUz5BC
 Q/uNzpjI/9iGZJSN5S3fQP5cTtFfeV2na7SkLN7ySx2ymeOFDBEKs1+fjbiG1YP39oHXfLPjYJn
 db8M7uRiKVx8xdMKN26MfPUXZNp7sFE39A/VBB7HhxuM4P6PKdWEjzP6sCwkGnt0GZantNXQ4lm
 Aklq3sRmE22vo/fMuQsQ8GaWBn1mxfWymJRUT3j2qIar/lyKsFVMT75o0KMO7kUWgaCqsx7bGqC
 WV1VFLHwlrqsmnQeKtaLPOjZmXRQf7QhtHGQyfTovRwK4u1RXEn5IQsrc=
X-Received: by 2002:adf:e007:0:20b0:4be:385b:afde with SMTP id
 ffacd0b85a97d-4e33f316b4emr4149068f8f.46.1797003867304; Fri, 11 Dec 2026
 07:44:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211154059.778777-1-neelx@suse.com>
In-Reply-To: <20261211154059.778777-1-neelx@suse.com>
Date: Fri, 11 Dec 2026 16:44:15 +0100
X-Gm-Features: Aa3M54rblrsnODLdPFHQMT99RM7RGm3goW7HTtUvKhpZubcg7Wht3t2odEW_-Xc
Message-ID: <CAPjX3FcAxmh5SNHxijBKBxcPWOozqVJ+_FBMqbV4O_=MjfWOpg@mail.gmail.com>
To: Eric Biggers <ebiggers@kernel.org>, linux-fscrypt@vger.kernel.org
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xc3F0-00000000686-3rrK
Subject: Re: [f2fs-dev] [PATCH v2] fscrypt: Don't limit filesystem to 8
 devices
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Daniel Vacek via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Daniel Vacek <neelx@suse.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 at 16:41, Daniel Vacek <neelx@suse.com> wrote:
> When a blk_crypto_key starts being used or is evicted, fs/crypto/ calls
> fscrypt_get_devices() to get the filesystem's list of block devices,
> then iterates over them and calls blk_crypto_start_using_key() or
> blk_crypto_evict_key() on each one.
>
> Currently, the block device pointers are placed in a fixed stack array
> of 8.  This will be a limitation for btrfs implementation which may
> use more than 8 devices.
>
> Instead, let the filesystems iterate over their block devices and call
> the given functions themselves.

v2: addressed a build issue and documentation fixes suggested by Sashiko

> Signed-off-by: Daniel Vacek <neelx@suse.com>
> ---
> To: Eric Biggers <ebiggers@kernel.org>
> To: linux-fscrypt@vger.kernel.org
> Cc: linux-fsdevel@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-f2fs-devel@lists.sourceforge.net
> ---
>  fs/crypto/block.c       | 65 ++++++++++++++++++++++++-----------------
>  fs/f2fs/super.c         | 30 ++++++++-----------
>  include/linux/fscrypt.h | 22 +++++++-------
>  3 files changed, 63 insertions(+), 54 deletions(-)
>
> diff --git a/fs/crypto/block.c b/fs/crypto/block.c
> index 67df7cdbacaa..f953d859e3cf 100644
> --- a/fs/crypto/block.c
> +++ b/fs/crypto/block.c
> @@ -22,16 +22,6 @@
>
>  #include "fscrypt_private.h"
>
> -static unsigned int
> -fscrypt_get_devices(struct super_block *sb,
> -                   struct block_device *devs[FSCRYPT_MAX_DEVICES])
> -{
> -       if (sb->s_cop->get_devices)
> -               return sb->s_cop->get_devices(sb, devs);
> -       devs[0] = sb->s_bdev;
> -       return 1;
> -}
> -
>  static unsigned int fscrypt_get_dun_bytes(const struct fscrypt_inode_info *ci)
>  {
>         const struct super_block *sb = ci->ci_inode->i_sb;
> @@ -75,6 +65,40 @@ static void fscrypt_log_blk_crypto_impl(struct fscrypt_mode *mode,
>         }
>  }
>
> +static int fscrypt_for_devices(struct super_block *sb,
> +                              fscrypt_device_key_func device_key_func,
> +                              const void *args)
> +{
> +       if (sb->s_cop->for_devices)
> +               return sb->s_cop->for_devices(sb, device_key_func, args);
> +       return device_key_func(sb->s_bdev, args);
> +}
> +
> +struct fscrypt_start_using_key_args {
> +       const struct blk_crypto_key *blk_key;
> +       struct fscrypt_mode *mode;
> +};
> +
> +static int fscrypt_start_using_key(struct block_device *dev,
> +                                  const void *args)
> +{
> +       const struct fscrypt_start_using_key_args *my = args;
> +       int err = blk_crypto_start_using_key(dev, my->blk_key);
> +
> +       if (err)
> +               return err;
> +
> +       fscrypt_log_blk_crypto_impl(my->mode, dev, my->blk_key);
> +       return 0;
> +}
> +
> +static int fscrypt_evict_key(struct block_device *dev,
> +                            const void *blk_key)
> +{
> +       blk_crypto_evict_key(dev, blk_key);
> +       return 0;
> +}
> +
>  int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>                                      const u8 *key_bytes, size_t key_size,
>                                      bool is_hw_wrapped,
> @@ -87,9 +111,7 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>         enum blk_crypto_key_type key_type = is_hw_wrapped ?
>                 BLK_CRYPTO_KEY_TYPE_HW_WRAPPED : BLK_CRYPTO_KEY_TYPE_RAW;
>         struct blk_crypto_key *blk_key;
> -       struct block_device *devs[FSCRYPT_MAX_DEVICES];
> -       unsigned int num_devs;
> -       unsigned int i;
> +       struct fscrypt_start_using_key_args args;
>         int err;
>
>         if (is_hw_wrapped && !inlinecrypt) {
> @@ -118,13 +140,9 @@ int fscrypt_prepare_inline_crypt_key(struct fscrypt_prepared_key *prep_key,
>         }
>
>         /* Start using blk-crypto on all the filesystem's block devices. */
> -       num_devs = fscrypt_get_devices(sb, devs);
> -       for (i = 0; i < num_devs; i++) {
> -               err = blk_crypto_start_using_key(devs[i], blk_key);
> -               if (err)
> -                       break;
> -               fscrypt_log_blk_crypto_impl(mode, devs[i], blk_key);
> -       }
> +       args.blk_key    = blk_key;
> +       args.mode       = mode;
> +       err = fscrypt_for_devices(sb, fscrypt_start_using_key, &args);
>         if (err) {
>                 if (err == -EOPNOTSUPP && is_hw_wrapped)
>                         fscrypt_err(
> @@ -148,9 +166,6 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
>                                       struct fscrypt_prepared_key *prep_key)
>  {
>         struct blk_crypto_key *blk_key = prep_key->blk_key;
> -       struct block_device *devs[FSCRYPT_MAX_DEVICES];
> -       unsigned int num_devs;
> -       unsigned int i;
>
>         if (!blk_key)
>                 return;
> @@ -159,9 +174,7 @@ void fscrypt_destroy_inline_crypt_key(struct super_block *sb,
>          * Evict the key from all the filesystem's block devices.
>          * This *must* be done before the key is freed.
>          */
> -       num_devs = fscrypt_get_devices(sb, devs);
> -       for (i = 0; i < num_devs; i++)
> -               blk_crypto_evict_key(devs[i], blk_key);
> +       fscrypt_for_devices(sb, fscrypt_evict_key, blk_key);
>
>         kfree_sensitive(blk_key);
>  }
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index 1071059f2cc2..c1a1ca83a7ca 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -3853,27 +3853,21 @@ static bool f2fs_has_stable_inodes(struct super_block *sb)
>         return true;
>  }
>
> -static unsigned int
> -f2fs_get_devices(struct super_block *sb,
> -                struct block_device *devs[FSCRYPT_MAX_DEVICES])
> +static int
> +f2fs_for_devices(struct super_block *sb,
> +                fscrypt_device_key_func device_key_func,
> +                const void *args)
>  {
>         struct f2fs_sb_info *sbi = F2FS_SB(sb);
> -       int ndevs;
> -       int i;
> -
> -       static_assert(MAX_DEVICES <= FSCRYPT_MAX_DEVICES);
> +       int i, err;
>
> -       if (!f2fs_is_multi_device(sbi)) {
> -               devs[0] = sb->s_bdev;
> -               return 1;
> -       }
> -       ndevs = sbi->s_ndevs;
> -       if (WARN_ON_ONCE(ndevs > FSCRYPT_MAX_DEVICES))
> -               ndevs = FSCRYPT_MAX_DEVICES;
> +       if (!f2fs_is_multi_device(sbi))
> +               return device_key_func(sb->s_bdev, args);
>
> -       for (i = 0; i < ndevs; i++)
> -               devs[i] = FDEV(i).bdev;
> -       return ndevs;
> +       for (i = 0; i < sbi->s_ndevs; i++)
> +               if ((err = device_key_func(FDEV(i).bdev, args)))
> +                       return err;
> +       return 0;
>  }
>
>  static const struct fscrypt_operations f2fs_cryptops = {
> @@ -3888,7 +3882,7 @@ static const struct fscrypt_operations f2fs_cryptops = {
>         .get_dummy_policy       = f2fs_get_dummy_policy,
>         .empty_dir              = f2fs_empty_dir,
>         .has_stable_inodes      = f2fs_has_stable_inodes,
> -       .get_devices            = f2fs_get_devices,
> +       .for_devices            = f2fs_for_devices,
>  };
>  #endif /* CONFIG_FS_ENCRYPTION */
>
> diff --git a/include/linux/fscrypt.h b/include/linux/fscrypt.h
> index ecf825cafa6a..004d924f8e5d 100644
> --- a/include/linux/fscrypt.h
> +++ b/include/linux/fscrypt.h
> @@ -52,11 +52,11 @@ struct fscrypt_name {
>  /* Maximum value for the third parameter of fscrypt_operations.set_context(). */
>  #define FSCRYPT_SET_CONTEXT_MAX_SIZE   40
>
> -/* Maximum supported number of block devices per filesystem */
> -#define FSCRYPT_MAX_DEVICES    8
> -
>  #ifdef CONFIG_FS_ENCRYPTION
>
> +typedef int (*fscrypt_device_key_func)(struct block_device *dev,
> +                                      const void *args);
> +
>  /* Crypto operations for filesystems */
>  struct fscrypt_operations {
>         /*
> @@ -181,20 +181,22 @@ struct fscrypt_operations {
>         bool (*has_stable_inodes)(struct super_block *sb);
>
>         /*
> -        * Retrieve the list of block devices to which the filesystem may write
> -        * encrypted file contents.
> -        *
> -        * This writes the block_device pointers to @devs and returns the count
> -        * (between 1 and FSCRYPT_MAX_DEVICES inclusively).
> +        * Walk the list of block devices to which the filesystem may write
> +        * encrypted file contents and call the given function on each such
> +        * a device.  The given device_key_func() may possibly sleep so any
> +        * for_devices() implementation should call it from preemptible context.
> +        * for_devices() should also return and pass with the first error
> +        * from the device_key_func().
>          *
>          * If the filesystem is block-based and can use multiple block devices
>          * (other than block devices that aren't used for encrypted file
>          * contents, such as external journal devices), then it must implement
>          * this function.  Otherwise it's not needed.
>          */
> -       unsigned int (*get_devices)(
> +       int (*for_devices)(
>                 struct super_block *sb,
> -               struct block_device *devs[FSCRYPT_MAX_DEVICES]);
> +               fscrypt_device_key_func device_key_func,
> +               const void *args);
>  };
>
>  int fscrypt_d_revalidate(struct inode *dir, const struct qstr *name,
> --
> 2.53.0
>


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
