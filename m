Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34DF606A325
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=HeEkdIrI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=TTvRHbTf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HNaOb9cW;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbJKL4BL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-Id:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=KG9MJRssX91jHtzqmjX5c3fUBOFqUFh+D1BvOdZ88EM=; b=HeEkdIrI0kS2//jVKsN6lCZYkY
	F0RqOz+qlbC+ES6uM+Rntr98uXW7ZJQL1redb8cnJl25E26PsytxfZHV/sR0avABCuu/2jtvv+9pp
	nqYdh01lGOn+284bEbTOZB+OIeKIijLlqJbvr2ZuqurFgz/Kvdk2+T2A3fqLHKaqhdjQ=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xc034-000000002kj-0GCv;
	Fri, 11 Dec 2026 12:48:30 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yifeichu24@gmail.com>) id 1xc031-000000002kb-3yqQ
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 12:48:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-Id:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bRx8U4NQvYwEOXsWTrjuz2lchMHU7OGY8D0Sbh/D0LE=; b=TTvRHbTfVICzFEyfWf+SIh8/1/
 y4vqCHTRKnEyvqK6PmsxyQJOSefGAKnLGsrXI/NZ+WaBNBQmXoAGiODJWoAV/9wyx3azcRM8aa41n
 Ov/DPsHYvo6wTEf50UEJ7KqDatpVxeEZIK3mLlLu9I5tp9H1QuG4QbjLK4u8MilJyak4=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-Id:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=bRx8U4NQvYwEOXsWTrjuz2lchMHU7OGY8D0Sbh/D0LE=; b=HNaOb9cW0QfBeZBgfA2N/aFmNz
 CAeYesrP9fNzPC4z6M8+uWtyD0t7YUxtWwaZjfk12PB1YC2b6089XCLxginr/RFanu6zPnS8yvKrw
 oQQISJ2X08SMiqaKyb03ktVUWEkVO5Q8ZfiNPVMyjp9IzuY4ymsYs6xPMbK0pDPHje2I=;
Received: from mail-pg1-f176.google.com ([209.85.215.176])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xc02x-0000000072m-3E8C
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 12:48:27 +0000
Received: by mail-pg1-f176.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so476461a12.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 11 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796993298; x=1797598098; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bRx8U4NQvYwEOXsWTrjuz2lchMHU7OGY8D0Sbh/D0LE=;
 b=IbJKL4BLLALH8uyAG3Mgzp8J4xzMZNcJNAxIQFTjMBlA8Xq65OpIsXUr6Wf9mXRinu
 SKPT+73hpHx5EndsGetD0xDsXUQEAKaOvmqogHt6DVsHs2Cd0hLSuln6nm9BaGmgfFdY
 BQKOYwcUhE/iZkD7a8hqIeuAwh+t9i/iPs41YJ4b1R51476H6JckAWUFzthV1xkRDxQt
 ktOKnwnw6xb5rMdjB8c142yM4kZm9tAyXfJ00qA89NO7lQMUCs8Oxe3IVlphePvbSRuf
 E/E+mdBB8JMFKM1W7I6oE2UELFKuu4iITKxCPiubEknLpxekLcONRzgk4oxkR1Q+/y1n
 4Eyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796993298; x=1797598098;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bRx8U4NQvYwEOXsWTrjuz2lchMHU7OGY8D0Sbh/D0LE=;
 b=tnQq2itX3trjRVrR6vCwROwJFjXedm8lM0A+hy2hKMiQpe01i3Zo3US08zKgI3P4LO
 KerivAqm6Y24Z7xPMCukPhdFxPqUczhmg+E8/mAgaH9Es2Lg3FQi2xcxgKhc34FQT7fx
 4jkFl3sfQClz1xik16lfSP8WkAlks95irBrBO27+mFaF2bEAmloydNAWu23c7TC6o1qu
 YVJhCaBpFrkSVln1J5+km0/QFk6IZXVZOFVtMbqIH8fPRIrcJAjCCboffWkGg7Nfl141
 UNL8hnZNjnzoLjChQ2AQONvF8AwyZyPP7+lioo3pImX2SS0OumRMwBA5aqPDL83wrFVk
 BdTg==
X-Gm-Message-State: AB4q+uETqYXrVPxxs5C1WBDM9nYG8zcdF6EGNJ5MRAnCUbQoyZr6TO2J
 21BqeGtwfWqz4VYmEsmNxe7i9Esm+Zm8OluXWChodRlsohfHuqsSZgDZNbceut4u
X-Gm-Gg: AZFdTZca2oaA5FE9Edd5TFTeSH+N4D3JBbh9vR/F9ewFBsUU0AjOj1wN4ovRmcx/hsm
 uqluGNueOAlfkAX4jbHhO9BSYxB9QwJlZ8LfAl6NcYf0TWWe+rMuDGhVXAhywAYC3TRnsOTVv41
 F2NC5aOcpSiotRy/ZgF8pqcDksyHlnXAzQJD4ib8uUVozbxK278r2mJ6aga8daIf7qEjKEmVIlC
 L64RwSYHKvxIfPJvJjzR5gMIfwrbWhWaMT6ZhmWo/AHqvUGEPrdBQCQ3FPjwUebazIk7RMPh9mX
 PFBdz3Z5vaihY2L3dZHczAaThR03oxCTsCfIR1JiSLe28Aeh5XiTVos/i5ABwTjJWDnfUjlwxWz
 FFIbqCekdhzI0jNE8QBhhWA879Tb9/w8168hfZZBZmaLXf/yPTz819hYO6V7UWjo55M/SpfiPs9
 KJAzEZhtD7vRomCpqveeXGzOeMoq+gtj/IRMVs/Dz8GK7x6CAp9i2GxHyo7e/XOyC0nlGfKRnHE
 mYJEK5946LLwEFNsazsWzXtiIf1yGYc27qwHedPfN8pujyFBWLI1NhfFzVIPwL0LOALmirRjKk+
 RJzrTu5dOvt4j4UL5nNHOrbULo1NXSvri/2+sKgtTYM=
X-Received: by 2002:a17:90b:5291:b0:3b5:348b:9322 with SMTP id
 98e67ed59e1d1-3b8ba836af3mr2346714a91.30.1796993297872; 
 Fri, 11 Dec 2026 04:48:17 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e8be0859casm551981b3a.27.2026.12.11.04.48.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 04:48:17 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Date: Fri, 11 Dec 2026 12:48:11 +0000
Message-Id: <20261211124813.719943-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.1 (/)
X-Headers-End: 1xc02x-0000000072m-3E8C
Subject: [f2fs-dev] [PATCH v2 0/2] f2fs: don't drop a failed symlink rollback
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, linux-kernel@vger.kernel.org,
 Yifei Chu <yifeichu24@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two error paths in fs/f2fs/namei.c lose the result of the operation they
depend on, both while a symlink is being created and its name has to be
taken back:

 1/2 f2fs_unlink() returns 0 when f2fs_find_entry() finds nothing, because
      @err still holds the result of f2fs_dquot_initialize().  A 0 there
      cannot be told apart from a successful removal, and the rollback in
      f2fs_symlink() needs exactly that distinction.

 2/2 f2fs_symlink() discards the return value of that rollback.  When the
      rollback fails (cp_error, quota, orphan slots), the entry may stay
      behind pointing at an inode with no symlink body, and the caller is
      told nothing about it.

Observed on 7.2.4 with the in-tree fault injection points FAULT_PAGE_GET
and FAULT_ORPHAN: symlink(2) failed with -ENOMEM, the entry was still
present after a remount, and readlink(2) on it failed.

v2: the third patch of v1 (report a failed sync in f2fs_unlink()) is
dropped.  It changes no behaviour -- the entry is gone by then, and
->unlink() must not fail or vfs_unlink() skips the dcache and mount
cleanup -- and whether the other IS_DIRSYNC call sites should report the
same way needs a separate decision.  The two remaining patches are
unchanged.

base-commit: 6779b50faa562e6cca1aa6a4649a4d764c6c7e28

Yifei Chu (2):
  f2fs: return an error when the entry to unlink is not found
  f2fs: don't hide a failed symlink rollback

 fs/f2fs/namei.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
