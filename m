Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECFE606A31F
	for <linux-f2fs-devel@archiver.kernel.org>; Fri,  1 Jan 2027 11:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cNVpeFeF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=dNfxE+Cr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CwQC2fsf;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXyKNaQ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=dJ3Z+AXlI7wGsczS//scfo1J4WMbQcQka6UDCMuUkXc=; b=cNVpeFeFwASFeq6k256ZKy9KoX
	LuVu9aEZg7xnsCO+8CxmDUUfBl8rKSUxIUe11/Fokohh/5O86kMnWm3sQAFn9K42FFGR5ieRmuqyX
	c8CAk/ymmdJeNmqCW0/2Ljzzat/+0NWzTmYHjeTMXQMUG5B0vSJmXhogHtPM+JwkWaA0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xjb0f-000000002QY-0SI7;
	Fri, 01 Jan 2027 11:41:25 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <karimjobeily@gmail.com>) id 1xjb0c-000000002QR-1Nfs
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:41:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l9ro/RBUGyBeE77vE/O+J0HeH5mWTwgsU4z1YlLqgxg=; b=dNfxE+CrvDpESS9JX75H4xdWCX
 YDOC4dkSRB7ptUxaJw2y12Oiiyou2zPq3UJ8IGjOC6mR1R6g9yCqJYiCPT+AGMHWgYRnMtNCR4nc6
 w2KngZoA+eJpcFrrBCKf6va2TDh6Foo3mbEmVeupsIugOJm9stMh5TwLFE0oLAt2edbs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=l9ro/RBUGyBeE77vE/O+J0HeH5mWTwgsU4z1YlLqgxg=; b=CwQC2fsf1DW6Ibi9VOeOL0hoEO
 GeQ6snNNU+SKT2dQCpsXqVecEuY6yvgNGuJ+x+mrlAW82RapIMUXVXJBkdRHOzMgOl1DF2ntuXT9/
 E1QMs76F2L94SDnt0iOA/tGR0NfG8n7uie5rUcIcG5M04FP8TD/wfJ6OJrap/ypcpBOM=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xjb0b-000000008Gw-3LbN
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 01 Jan 2027 11:41:22 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so73856855e9.2
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 01 Jan 2027 03:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798803675; x=1799408475; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l9ro/RBUGyBeE77vE/O+J0HeH5mWTwgsU4z1YlLqgxg=;
 b=HXyKNaQ/BWtnlPWQe/WYUca1bOYEdL80Xm5x3mnOjHSq0AF1nAxQMdE9mdR1Q8Mvhk
 UTJZ2zOcp5DtUV71BMlr6booLIMG2hPpOAiE88JVi4UuEv/ytk41obH2fQgCJ/K9NffA
 GYSSRBVfUeBIdMOP3RaQQGxtIPXp57sqTEG0FC1nWJ0+QSN1BhT+B5aZKwhh0Bnl1RwG
 GPazzshLcMSCRJH9dgDCQn5RfMC/tNlaZRCa5KUhcgAGe0Tbcp0jthuZD3QzslBuFQDE
 +HCIi0m/q+OhI2HrCOjHjfS1cWJ/ezTz3P8VX9L5CYKxuYhZicde6JdN/lssipt33M/s
 Wq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798803675; x=1799408475;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l9ro/RBUGyBeE77vE/O+J0HeH5mWTwgsU4z1YlLqgxg=;
 b=rj9zC2mv7dP2eLQ+s7a1JrNS/SnpfkcRUi9GNW9KmtCZeT+rOGVoXmsnqdoxDlYfTa
 W2R/0+8yHbRjuJAbfLXlVGLy2pKhqY8VKTeLqhovYxKiZWCZs7qillFal5GWKuQ7LStK
 i5muxCoH1O5f2XHaJd5XJGZDUILYlodAdKg4En9HEpN9nKOCl3PV/4q46lvWzlp/FL3A
 KX6H/es1EnMOWqy/FZhHipGlIIocQ5+xMy3S5qMLStqUy1hi7cUw5OtdSBLTDo1Q471n
 L1sEUTcdK03ncUf1fIwv583lIc1PVNHC645k0AhVSaCxDoche27TCVBr9VZKfqrZ0uTT
 aWvw==
X-Gm-Message-State: AB4q+uGw4NMQKd4uwF1Nrv/G4Ze61/LCA9PCpagCdsR1y0fIcVtZak8c
 8T8XpiIaqOwxAwegoUlTKf2DpEtJ91g9YvJAj1XK7u/WkG+VtwRzm1PJ
X-Gm-Gg: AZFdTZfJ9kz97SsVSl1CP/WRvCkjaTddSssfjxRCRIS4nuo011MoLkNXHK9D9NT6dfj
 awRLX2cPcMslZ+m9631m3csaM/gMpfdUW0F0Oe72Ca9vgP+d1HBQz9ZRVS7DQuKTKjrUr/pEP1h
 Av2q8/pDiMfd3rQFaupHBo7+2JJOLlcXG4CerRgxpksbjGdXuMb88gChflf3TZNowmTMGqcRD6h
 PSdgeGLGpF8agFq2rgvP3w/dhYBgUji4S1rD7LxxPpyF/+aZeL/zDWJDzCDEBmudBo+AsDZXZG+
 gsELCWLqhY2o2LciUaEuq8ifdl85kxRRvMghff1oo35iZYBPPLm379snjBXVdPz+G0jgomtuMk9
 LAU+Igb5BAhVVtuewMdjJufJ8AzBYtAcE4eXkdDEhYK/E7kSTO+Bllynm0tFcc7BTZ5KlcxHMSH
 NidH/OESca6RzTPJz84F1Wpy/hJ6Q1AgR7fbo+uh3UuRqvqG/5l9fZH4TEPu2Yby4USJD9cFzZD
 5ws0PpDNIpUAOGSC8ZMFCO0I3wl2icMOBS/tH0DehRoYNraD3x9oBh1yOdCVX1RcUlSutnhZwr6
 QQy9suETSRdCf2Ouw/8jI2XxCS+U2zBMOj8e
X-Received: by 2002:a05:600c:1381:b0:4bf:3357:2eef with SMTP id
 5b1f17b1804b1-4bf335730e7mr256025965e9.33.1798803675206; 
 Fri, 01 Jan 2027 03:41:15 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5f32ab1sm1198588255e9.3.2027.01.01.03.41.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 03:41:14 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>
Date: Fri,  1 Jan 2027 13:41:10 +0200
Message-ID: <20270101114111.455182-3-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101114111.455182-1-karimjobeily@gmail.com>
References: <20270101114111.455182-1-karimjobeily@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xjb0b-000000008Gw-3LbN
Subject: [f2fs-dev] [PATCH 2/2] f2fs: punch holes that start at or beyond
 i_size
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fallocate(FALLOC_FL_KEEP_SIZE) preallocates blocks beyond i_size, and
punching a hole is a way to give them back.  f2fs_fallocate() returns
without doing anything when the hole starts at or beyond i_size, so
the blocks stay allocated:

  # xfs_io -f -c "pwrite -q 0 4096" -c "falloc -k 0 64k" -c fsync /mnt/f
  # stat -c "%s bytes, %b sectors" /mnt/f
  4096 bytes, 128 sectors
  # xfs_io -c "fpunch 4096 61440" -c fsync /mnt/f
  # stat -c "%s bytes, %b sectors" /mnt/f
  4096 bytes, 128 sectors

XFS, btrfs and tmpfs free the blocks.  ext4 has the same early return;
a fix for it [1] and a generic test [2] are under review, and that
test fails on f2fs for the same reason.

Remove the early return, which commit 14cecc5cd6ed ("f2fs: skip
punching hole in special condition") added.  The first block of the
hole can now lie beyond i_size too, and punch_fill_zero() skips it.
An inode with inline data has no block beyond i_size, so return early
for it as before, instead of converting it for nothing.

With this, the second stat above shows 8 sectors.

An AI coding assistant (Claude) was used to find this and to write this
patch and its description.

[1] https://lore.kernel.org/r/20261213152842.56121-3-dingf3ng@gmail.com
[2] https://lore.kernel.org/r/20261212075112.90119-1-dingf3ng@gmail.com

Fixes: 14cecc5cd6ed ("f2fs: skip punching hole in special condition")
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
 fs/f2fs/file.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index 23a77ddf2..79925501c 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1538,6 +1538,10 @@ static int f2fs_punch_hole(struct inode *inode, loff_t offset, loff_t len)
 	loff_t off_start, off_end;
 	int ret;
 
+	/* an inode with inline data has no blocks to free beyond i_size */
+	if (offset >= i_size_read(inode) && f2fs_has_inline_data(inode))
+		return 0;
+
 	ret = f2fs_convert_inline_inode(inode);
 	if (ret)
 		return ret;
@@ -2393,9 +2397,6 @@ static long f2fs_fallocate(struct file *file, int mode,
 	inode_dio_wait(inode);
 
 	if (mode & FALLOC_FL_PUNCH_HOLE) {
-		if (offset >= inode->i_size)
-			goto out;
-
 		ret = f2fs_punch_hole(inode, offset, len);
 	} else if (mode & FALLOC_FL_COLLAPSE_RANGE) {
 		ret = f2fs_collapse_range(inode, offset, len);
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
