Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA5C606A683
	for <linux-f2fs-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=PXIY1SO7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=idJ/27Y/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=SB4ppmRW;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuhORmOR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:Message-ID:Date:To:Sender:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KsSWzh1latq4QkxKXQY95Q1LfX1SDfcBiiO6ZYE8Oss=; b=PXIY1SO78i723yomtEgfCIn3W2
	r7Lit13EF/9IeCsLK1m5JmA5hM7GmH6yV5DgK4jUwZtMWzCLKqN6Ar6U2r6AVDt6aRCVOrrWXuqxW
	mmJT2Vh8IWaxvBDZzp+vgyKzN2BqZDkrogR6pzOofm5HH42Da27oTzwQLEyGJDph54sU=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xj5bT-000000002Da-19jq;
	Thu, 31 Dec 2026 02:09:19 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <chao@kernel.org>) id 1xj5bR-000000002DT-21mc
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 02:09:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1AhV0yZRKHLaYCLwk81Z5TpgaMAInt6WpQrC5mrghTc=; b=idJ/27Y/h93Vo4PB0VkabPrz+7
 FtozIHVQDByEgfnLY4+uB7UWIUodjixOrY5yRNYNuJ5Ei9abRCx1RNxrDc/6Dr63ae/i/ykJogHyv
 OaRoH1nq09Q8fNJTbsKPAWLQzJVCwz8vQiZecg3xE+CBBh17709BNCHAoTx9XFd6yhVo=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=1AhV0yZRKHLaYCLwk81Z5TpgaMAInt6WpQrC5mrghTc=; b=SB4ppmRW8Tt5Yi/gfdtrYxP7uW
 p73s5H8bJbPUBcAjMGvvZ23HgEmCecOOyFhjXR9EthvUIjRpD14iPcSUav9oKMi4xDC/p3ab2rPmo
 4pxPi+fpb8Mw85fHBH8GDGfkmk03jznaSVcdUuKP6wtCzbb1wzek+Z+BQ0sJ6zO09Fjw=;
Received: from sea.source.kernel.org ([172.234.252.31])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xj5bQ-000000007XK-0VFQ
 for linux-f2fs-devel@lists.sourceforge.net;
 Thu, 31 Dec 2026 02:09:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB90B43EE5;
 Thu, 31 Dec 2026 02:09:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F76F1F000DA;
 Thu, 31 Dec 2026 02:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798682950;
 bh=1AhV0yZRKHLaYCLwk81Z5TpgaMAInt6WpQrC5mrghTc=;
 h=From:To:Cc:Subject:Date;
 b=UuhORmOR5zkgVSBBF1hhaxsA6KdrSMkCjjzSco18sL/wHtUGW1dg/ozhtmCELqGL9
 rsVAvRbOpYbsvy3crwuTdADGvRKxqvGZobkYjFqVMTxoJ60X3T3q3mWdSm6YuBzlHt
 cDpI0W8b5JdX/RLwyuCbm/EgMwcY6WA8TMndbooDC6jf81XNjdGIfWY7HTTF7G/ErU
 of1C/b8+iSHo4EOReSDYJ0+VMtZLMWPNC7qY4L/cQ/ib6A7YeaG/lIMcBo2ScmLw7s
 iWdDIXZ6YAepSe0ek0SV4syhaJ3g6m8LNjlaqbtfENSMUtIR3lCDZLXHY2J8wSajYZ
 MwsJpbPaRRy/g==
To: linux-fscrypt@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>
Date: Thu, 31 Dec 2026 02:09:03 +0000
Message-ID: <20261231020902.1116488-4-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xj5bQ-000000007XK-0VFQ
Subject: [f2fs-dev] [PATCH v3 0/2] fscrypt: propagate errors in permitted
 context check
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Chao Yu via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Chao Yu <chao@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Xiubo Li <xiubo.li@clyso.com>, linux-mtd@lists.infradead.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, ceph-devel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, fscrypt_has_permitted_context() returns a boolean and falls back
to "forbidden" on any error (e.g. -ENOMEM) when retrieving an inode's
encryption context or policy.  As a result, callers warn about an
"Inconsistent encryption context" and return -EPERM (or -EXDEV for
link/rename), turning transient failures into apparent encryption policy
violations.

This series fixes an independent bug in ceph_atomic_open() first, and then
replaces fscrypt_has_permitted_context() with
fscrypt_check_permitted_context() so callers only warn on and report -EPERM
for real policy violations while propagating other errors as is:

- Patch 1 fixes ceph_atomic_open() jumping to out_req with err == 0 on
  inconsistent encryption context, which triggered a VFS WARN() and
  returned -EIO instead of -EPERM.
- Patch 2 introduces fscrypt_check_permitted_context() (exported with
  EXPORT_SYMBOL_GPL()), converts all callers (fscrypt hooks, ceph, ext4,
  f2fs, and ubifs), and removes fscrypt_has_permitted_context().

Changes since v2:
- Rebase onto fscrypt/for-current (86d355d34e65).
- Add cover letter and base-commit.

Changes since v1:
- Patch 1: Add Reviewed-by and Tested-by tags from Xiubo Li.
- Patch 2:
  - Explicitly list missing encryption context (-ENODATA) and unparseable
    ceph encryption context (-ENOBUFS) in the commit message table.
  - Mention EXPORT_SYMBOL -> EXPORT_SYMBOL_GPL change in the commit message.
  - Drop Cc: stable@vger.kernel.org due to backport conflicts on v6.12/v6.18
    and errno behavior changes for invalid/missing contexts.
  - Fix 6 checkpatch --strict parenthesis alignment nits.

Chao Yu (2):
  ceph: return -EPERM on inconsistent encryption context in
    ceph_atomic_open()
  fscrypt: don't report errors as policy violation in permitted context
    check

 fs/ceph/file.c          | 17 ++++++++++------
 fs/crypto/hooks.c       | 38 +++++++++++++++++++---------------
 fs/crypto/policy.c      | 45 ++++++++++++++++++++++++-----------------
 fs/ext4/namei.c         | 18 ++++++++++-------
 fs/f2fs/namei.c         | 15 ++++++++------
 fs/ubifs/dir.c          | 15 ++++++++------
 include/linux/fscrypt.h |  8 ++++----
 7 files changed, 93 insertions(+), 63 deletions(-)


base-commit: 86d355d34e65da9a2d131bbebaa247b6b049823a
-- 
2.49.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
