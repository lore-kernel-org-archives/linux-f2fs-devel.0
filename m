Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C739606A322
	for <linux-f2fs-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:45:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ZOQ/qjTW;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=aiorCEnZ;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=Yj7VgC+x;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sr0Wdmj0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=aqnqMJy0kI3+goEvNc8oP4yJo6zx06tLIVqVhTmOJWc=; b=ZOQ/qjTWC007n4uDWiMEElhIvM
	8obCpV827o3P5mUpaixFf9lYK8g+pZFFVlrol/bDAn4IFIU3f4/QlfwuHiS2d0Mh4sugaYIzgyvrQ
	v+eGAjZi0hvrE5yR8Sjep3ZLH+Q13BmIu91ehqTlqLS0WWOytcxcbkC1D8qmIbiDSodM=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xYs96-000000008EC-12Tl;
	Wed, 02 Dec 2026 21:45:48 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <daeho43@gmail.com>) id 1xYs95-000000008E2-0gkj
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 21:45:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=id2CLNfmt9QWqctc1rKVFvh3ezi/zSsBpcLjkBBoKFU=; b=aiorCEnZRiYI/cxaWslaHM5s/4
 6hVfmOBIdDmSGsjsr8uGFNBDaH3wAK57//1YnyBEVOeuQiUN5/6cfdfkNOzakMedk8CSMftWC20Bp
 aVaXGdq+u64mnMtCOa0Enfb9VorNy8WVnGa172GIS64cjILqeOIFXurFXbgjLOfMevko=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=id2CLNfmt9QWqctc1rKVFvh3ezi/zSsBpcLjkBBoKFU=; b=Yj7VgC+x9sP8+3uhx4xIPsk/vN
 gCahm6Gsu8l+m9jb/HRF6OlAJEHtr5TFJ0nHTWi5MzGtGvx96uolYzflhBBBZMntXy/YBzcP3SV1S
 /kvbnFpGce0P2OJRAEyRg5ToSMLPXKArtobg99A0vDuXLLrHR3nwNFGij7EXXo2K0F1Y=;
Received: from mail-pg1-f169.google.com ([209.85.215.169])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYs94-000000002ff-2tXg
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 02 Dec 2026 21:45:47 +0000
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-cde827b7b95so5000731a12.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 02 Dec 2026 13:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796247941; x=1796852741; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=id2CLNfmt9QWqctc1rKVFvh3ezi/zSsBpcLjkBBoKFU=;
 b=Sr0Wdmj0HGIHSWcUgC/KceCdPIF01cW1ywT1b++HNsfbvTtLftiL/4g5Cfthy8eJY1
 L8uhcV7868J0EOA5zjx+zVVYhp8cA+6tuhWVE99njd731DqDm8hog1h225MyYhDSUW9o
 vIRLXkmhAvok4v1mtfNxI4n9xmv1UTW7AxFzGFkxES/KPvXoni9f++9qcnGOQKOi98LO
 b9i5d6lkxomkgCANjH9JWJYiOhKWmb2U0QNAu7sMakazj+HBlVKw8xIS0rai4jIKKa6E
 ZnunoA6P55y7w6ycvzXCP5LHa29crx2xwCe9Qy+sKyYAMRO6azW+myQ/0y/YaWLVwBeB
 PcgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247941; x=1796852741;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=id2CLNfmt9QWqctc1rKVFvh3ezi/zSsBpcLjkBBoKFU=;
 b=ZQo1TcXinAqnwdgDVxTYBwL/rJ5huyWiWXJFrd4qvFaKS2efB093Gj8pM0dxnf52RX
 KaDAmHxt7GFB1UTCi7xl8wWU0z85kemKrOvm1jmGMMgYlgHxtcULqUowYHzias63pmkg
 wD6oFoIC/nAlg5aYMdKKkqLk14CTy/raDSTD/kG9hLBuYlQgOfbyFt+G91k9nQs9FV9E
 iZ5cPZ6FC+ZyjNpWznrrEWo7zASV1M9hW4l2htHaSFcWHO87nxpLHxMcHy4mIuJYXWbJ
 GZCmohlhh6kjJf/yI/gU03T9ywCclCcbXj+9wk4+YpQNm2ooc4xKnuoWMVZ35gBoSSrJ
 /0LQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGDlrEWcaaVomNVqdcyLk2nltiwxmE/W/lR9CUcjjYwxcwqioc3XmfrvRgxRp1Ai6dvgwfAPZmBDejWjQvSaGmW@lists.sourceforge.net
X-Gm-Message-State: APuU4Z9oLWIjvBodinrSXZ8mUfs2aviFkeTu4t6Y88EKTKE9D8p//mkS
 xk8VhqB+0umZGKo7vuBHqdf3nLlIZfUrQtrv1SVnOBNgsRkFTCiaL6+Z6AVTvw==
X-Gm-Gg: AZFdTZc+GwKgy+2y70LtLzDKG6Ddgp92krZB82hnVEiTLE7RxkgY5gLLNOZcUGyKVwM
 WcILoFskgjXZnfpnf9jWiTeC1uEopNIe7Eo60BY8nnX55z8S4cn9Dc6thzrF7j3favfL19XacAX
 +VpHb/JM9LbQjfgZig9Ap+q2obr3fF0Rn/TwY0DrJL7vOzYc72wJdSSmrF8ulr7O7DctDPibF5Y
 IcpuWfwY+L9Ho4xuV7hz8Ha18N5Nbqi01vX4+K/Pi8ZV93JfMi5rDvyjXGfbw8mocBw5wqYu5ek
 cWCj0Cyq/HGuL1aGxLQSSCWLwUWftarFyiIs7jRuBx49SghHw6H+udPyIdJtEVc6ogVYQOUIRSx
 nJQI0KIOw7hlmHgZM0+oagWBFyKZbQJMeiPUDFaV3pGgp8OsfYFOCljsOK9GjibPohQDMYzXwrp
 ruLkCl5aRM5exIZzB/eT/g9Dn2ag6P7gz4DBlxiqpGT0si03de+bfi+fbSjtFRqMNuuvaAn3Jmr
 POUjmMCc9En1MPs49XfSMduHOCvpf7hwEOSbLyditzJoBwUmUbh40dDfkKg2Z6CMKJ8U554S2Cf
 +lDN2Fk6aIHirO5HFp/Fzf5/qWa5MqktTn4+Yosl9rzPLsrdRE/oVaB3jiP/v7bnQjkYBn4P9hC
 Ox29MQMpLGy8jxItWBq9+yJKBB3ANiVOp2d7Kh1wgwFzETg==
X-Received: by 2002:a17:90b:3d4d:b0:3b4:7cf:5e5b with SMTP id
 98e67ed59e1d1-3b41c93e808mr36458283a91.31.1796247940894; 
 Wed, 02 Dec 2026 13:45:40 -0800 (PST)
Received: from f2fs-test.c.googlers.com.com
 (193.67.125.34.bc.googleusercontent.com. [34.125.67.193])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fc28asm32252421a91.1.2026.12.02.13.45.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 13:45:40 -0800 (PST)
From: Daeho Jeong <daeho43@gmail.com>
To: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 kernel-team@android.com
Date: Wed,  2 Dec 2026 13:45:35 -0800
Message-ID: <20261202214535.972456-1-daeho43@gmail.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xYs94-000000002ff-2tXg
Subject: [f2fs-dev] [PATCH] f2fs: expose subpage_block feature via sysfs
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Daeho Jeong <daehojeong@google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Daeho Jeong <daehojeong@google.com>

f2fs can mount a filesystem whose block size is smaller than the page
size, down to 4KB. A kernel without this support rejects such a
filesystem at mount time, and userspace has no way to tell the two
apart. A tool that formats a device needs to know it before picking the
block size, e.g. to choose between 4KB and 16KB blocks on a 16KB page
kernel.

Add /sys/fs/f2fs/features/subpage_block, so that userspace can check
whether the running kernel supports a block size smaller than the page
size.

Signed-off-by: Daeho Jeong <daehojeong@google.com>
---
 Documentation/ABI/testing/sysfs-fs-f2fs | 2 +-
 fs/f2fs/sysfs.c                         | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-fs-f2fs b/Documentation/ABI/testing/sysfs-fs-f2fs
index e7e968c6df92..33948ebc560c 100644
--- a/Documentation/ABI/testing/sysfs-fs-f2fs
+++ b/Documentation/ABI/testing/sysfs-fs-f2fs
@@ -271,7 +271,7 @@ Description:	Shows all enabled kernel features.
 		inode_crtime, lost_found, verity, sb_checksum,
 		casefold, readonly, compression, test_dummy_encryption_v2,
 		atomic_write, pin_file, encrypted_casefold, linear_lookup,
-		fserror, metadata_cache, resizable_tail.
+		fserror, metadata_cache, resizable_tail, subpage_block.
 
 What:		/sys/fs/f2fs/<disk>/inject_rate
 Date:		May 2016
diff --git a/fs/f2fs/sysfs.c b/fs/f2fs/sysfs.c
index 430356e500af..1325985e8df7 100644
--- a/fs/f2fs/sysfs.c
+++ b/fs/f2fs/sysfs.c
@@ -1428,6 +1428,7 @@ F2FS_FEATURE_RO_ATTR(packed_ssa);
 F2FS_FEATURE_RO_ATTR(fserror);
 F2FS_FEATURE_RO_ATTR(metadata_cache);
 F2FS_FEATURE_RO_ATTR(resizable_tail);
+F2FS_FEATURE_RO_ATTR(subpage_block);
 
 #define ATTR_LIST(name) (&f2fs_attr_##name.attr)
 static struct attribute *f2fs_attrs[] = {
@@ -1604,6 +1605,7 @@ static struct attribute *f2fs_feat_attrs[] = {
 	BASE_ATTR_LIST(fserror),
 	BASE_ATTR_LIST(metadata_cache),
 	BASE_ATTR_LIST(resizable_tail),
+	BASE_ATTR_LIST(subpage_block),
 	NULL,
 };
 ATTRIBUTE_GROUPS(f2fs_feat);
-- 
2.56.1.915.g69d5ec7298-goog



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
