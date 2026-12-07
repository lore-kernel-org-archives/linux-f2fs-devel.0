Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C956606A696
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 23:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=UARl79eT;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=X8kvpTKS;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lTwqTI/H;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXqtGdRe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=qy8ZBbG2VQX06l4rHJq1NaRhzlch/DTvriv7SwyM0uU=; b=UARl79eTii8nRtKwyfWs9Cw2da
	bNrIoahouNBEOJxakOee+PEXkMVuRk2d5KEVD0t+yHjhk0oq8p6ne8EgoiF3xxRxfC876wWsKJ4CH
	Y/zxH3LdCSItsdxx/E4Vp0NW3RhI4faq0sIoC8TbgjLL7JSV3Q2Uopb5n1mRXvqZUeAk=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaiVm-000000006UF-3ETa;
	Mon, 07 Dec 2026 23:52:50 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <dennylin0707@gmail.com>) id 1xaiVl-000000006U8-2gZr
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 23:52:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dqiwfXtjBy7Jt3YoWrUJYg0EExENqwYZzVMWzfsJa2E=; b=X8kvpTKSrj0Oz86XwtrwpDqzbD
 EAJKYkV3ebGaGtoE5g1oijV9yyFXXtvErferdOA0cAZuXNFhnk+3C096iGoFyBzrQkofMB8xHSEXr
 uDCtDAXKyvGQXcjVDfhQwTmgUmVn8jByU+4n4ti1RxeDLD51+ZSCNtFHZA4b9o5LWPt8=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=dqiwfXtjBy7Jt3YoWrUJYg0EExENqwYZzVMWzfsJa2E=; b=lTwqTI/HaXls9/hpXKRxIeCKoM
 agy+MX+0fCrEOYGtGrORICWjvJgToluwJCjZz4/eLvfxlrIuses3NIzZ46C3ZP79hL08a4G5OQ/XI
 NXXfR0yvzKEs2Affz5VogUs9tbHBhYya0i6XJNjRPup+mJcFN+9Da1Wta7YYn/bGosLk=;
Received: from mail-dl2-f6.google.com ([74.125.229.134])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xaiVk-000000001a6-0vTb
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 23:52:49 +0000
Received: by mail-dl2-f6.google.com with SMTP id
 a92af1059eb24-1b5ed0cb6c7so824135c88.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 07 Dec 2026 15:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796687562; x=1797292362; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dqiwfXtjBy7Jt3YoWrUJYg0EExENqwYZzVMWzfsJa2E=;
 b=xXqtGdReU7nSKv4PrAkXcK0qILKL+pLhlMsBOCcekt2m5A2tGApBs41xCJiDN3yWvt
 qSjHkY0WKNzlnr5+ddpmmUL66bERueMjM3qOKhK4JZk3Kg2STseYFb2wRTNqq1bNG/TK
 pV+ByWT/Ab8nPslot08pDDSsljQiXm3i38OXGk/GTZXd5FsG+Dqs3VH7vOwiw8PquZzx
 HpJEo/B6alXDmxM/wMZC7cgb04xix1n/Al33Lm1qhXFv6nuryOBgrdD9mnQZvwcgb9YA
 5SAC1wDxdBhSz4+tS4nHk5UXgv6eN0eLzVdET75gbuUOhlCA4WOzAFUH/XOZUeHfIZyu
 +3Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796687562; x=1797292362;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dqiwfXtjBy7Jt3YoWrUJYg0EExENqwYZzVMWzfsJa2E=;
 b=TdkxRQ8MwKwVFP9XSGbvisW65XJYgSKy5EHzp85NHU73lYCHSH9rTwDE3nhjUsKJdN
 dPQEzRkPyhh2eShroJK3U0M0xe2/P6oRjIT+8PMjgUBB/Qn02FotCAPwtPJAlt5xFDeT
 3BHV1IWxff4jQcalgOxAt8962sHOcqc4+h4jUzQe0JwlKbD02e4U7ooQ2f8Ymtu0fi2c
 Lebi2Y8szEBTXIYCYxk0C/8eUQoLU6WmAKh5PxF4AnRjj6cSNfRHUGR5rhLcDx96C5jV
 OnJlbbdfgkufbSckpIgwn46j6x/kY1Sq83FoEZ4wjdDqkxRbSXiWDjE1XIe/DkOtd+Hw
 YH5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFd9h/KhBU9LUzwMaDxPgmoCLoEFZoajyMZdEF8QcxUzb5guCBixW0zdzLjCycspfWMrhoGsClzXGmEVN7IeKZ6@lists.sourceforge.net
X-Gm-Message-State: APuU4Z99XxtxPY17gdlGcNdPUw9oXrIx9d7u2eTYFQcvwiLmbpktC3GQ
 mdGzq+b1ImOguHUa78j57cxj+uygCZRQna7ylUYIkibuMc0rmonQOfZV
X-Gm-Gg: AZFdTZfew2fdhF3CUUwHK6nEM/DZ7C+dyOebOU5T+Lcej66m6rkiP/DRV3XBtHOERsA
 7hBToa9zQtyHMDvGLm6OyC4zJB5I1bBuWVY74+DiIyEBmCxwPgGMiOsHL+4LegaUE9Ss2fllBSL
 F5sghVwjDtsDEHHyutQuPdjHBq6yaWl4ccgfHjQJzYZnxZBWPF9iWuv6utx6JyhCc1/HJhXoAfT
 LaEcSm7mD8fmbKuIXm0LLnijKqqtxGClzi5SbZpcGj9pFY/anmTuSsQVyTywpDNSNP/IK/Yibxn
 Vr6Xy5K1G4VRFepftv+czbzzm7m4cTDpYnsw/Kh7RAsD38tZvTBuZ+Kp5VOqjrmDSmklAG3v9vb
 i8/0yZrvQZxJ3QuZRNPuJhBPFsIv9jSrMBca7z3dxY9NeYOIokHsV1mT2NkLDP7UWMY9By0ksuh
 mAJ1qHUdSg7MpQHZc6yvbhlHG10qEIYyoFW5qkQQJ6PGjAF+OtrRtEiO7gPsWkMYecrU0Ice8w1
 sk9KZMZhjZdKPlgh1kU/9x9P0OAGrN3npVwvrJ260FH0jpsF2hCmHTmn8kMX6INZz4WK2BXHR5J
 jiMnnj3cuoxj8fjDScNmAPJ+p8GA/PVbF/g+c275TL4TbRUqLTjPzBe2ovnOd+1gqHf/tSsDkc5
 uI9v55q6OFIzPT9Zl7c4LqxhDmSpmjMDuya1AIqx9
X-Received: by 2002:a05:7022:b1cd:20b0:18c:e014:6f1d with SMTP id
 a92af1059eb24-1b5d706b56cmr10992608c88.1.1796687562496; 
 Mon, 07 Dec 2026 15:52:42 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d63d04e7sm39328319c88.1.2026.12.07.15.52.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 15:52:42 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Date: Mon,  7 Dec 2026 23:52:30 +0000
Message-ID: <20261207235233.26615-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 1.1 (+)
X-Headers-End: 1xaiVk-000000001a6-0vTb
Subject: [f2fs-dev] [PATCH v3 0/3] f2fs: require write permission for ioctls
 that change per-file state
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, dennylin0707@gmail.com, daehojeong@google.com,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

F2FS_IOC_SET_PIN_FILE, F2FS_IOC_RELEASE_COMPRESS_BLOCKS and
F2FS_IOC_RESERVE_COMPRESS_BLOCKS change the state of the inode behind
the file descriptor without checking who the caller is, so any user who
can open a file read-only can change that state. Each patch requires
write permission on the inode in one of these ioctls.

inode_permission() does not depend on how the file was opened, so
f2fs_io can keep using read-only file descriptors and does not need to
change. It does refuse write access to immutable files, so these ioctls
now fail on immutable files as well.

Changes since v2:
- Drop the F2FS_IOC_IO_PRIO patch; the hint does not need write
  permission, as Jaegeuk pointed out.

Changes since v1:
- Check write permission with inode_permission() instead of
  inode_owner_or_capable(), as suggested by Chao Yu.
- Split into one patch per ioctl.

v2: https://lore.kernel.org/all/20261112214303.16198-1-dennylin0707@gmail.com/
v1: https://lore.kernel.org/all/20261108045722.12091-1-dennylin0707@gmail.com/

Hungyu Lin (3):
  f2fs: require write permission for F2FS_IOC_SET_PIN_FILE
  f2fs: require write permission for F2FS_IOC_RELEASE_COMPRESS_BLOCKS
  f2fs: require write permission for F2FS_IOC_RESERVE_COMPRESS_BLOCKS

 fs/f2fs/file.c | 9 +++++++++
 1 file changed, 9 insertions(+)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
