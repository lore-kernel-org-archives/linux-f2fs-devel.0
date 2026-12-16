Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5423B606A331
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:15:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lbZAhqgE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=jhYBEjJg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=NslXHFAu;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lB53v3/n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=NldQkcyXyz0HGLVT3XmEfnE2MXzip2fi4MKv4ojerys=; b=lbZAhqgEAnuYAPfcjo9Bq3R1xM
	yYrtCaZfZoxDhJw2G4zArtNLe/+4FnjIyXR63a4ryWZF4ZM0SKAp5ShPuvi9wTOC9AzSauktmFdX7
	6bKpnH0cm+UHLf87CbRrQbBD0lGlswoQWkqi5598LACZT6I8VbzJbrJ47JPH+NCctyXs=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdmz2-0000000028D-3jsO;
	Wed, 16 Dec 2026 11:15:44 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdmz0-00000000284-3Uff
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:15:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=; b=jhYBEjJgnNaaA++GfLGSI8NUiI
 +HFaB6fzM0XKL/s+gmoOmvFxT57Ynlv5vYL2/lM6l3Sc3GjkjWePisPtF3bII7SNEbOl5jnNvXNyS
 Mwx5HuJ/mmjpd94rOY3fHBl1QCb+PoSB9qtgjKPTPHyROw646ee5Pm0kvuAzFdWgX9Jk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=; b=NslXHFAu7jFdevMI4cRK1zov+v
 /FRtD3vUx5CESLXS/y4EBk2GmGjqtNeyakakPjhYXo3vwk5o9oL0F29f7Dnw36WHMdJjUqodkpncS
 cgjoLQkidZGMKRHtDsjVi316nRSvRsAM2qW3D+GD89sgpskhiqZedHFZm3WBTTz4b420=;
Received: from mail-ot1-f50.google.com ([209.85.210.50])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdmyz-000000004HY-23qG
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:15:42 +0000
Received: by mail-ot1-f50.google.com with SMTP id
 46e09a7af769-866259bd6eeso97607a34.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 03:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797419736; x=1798024536;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
 b=lB53v3/nDQJrMjYVeb+0rd7KDfcMf+DEkpDlxDwyHqj+Yg7h/AUapjw5XREd6KALi0
 /LcCm5iqVUUaKGjIoPccsPASjNbC77CKBR6ZJPwGIDGEZ5DdSZ6FClZ5gwyBUTpsQK7R
 z14RMjgJFa+LUCH0FkkSqnRuxWuzAYOV4liqU9sknz05DcA4xNuHigEyOChS4rQbTyXf
 VzbZjjrzbWdruHiiHXd+2Him2kcEqFvcooifZLWQZ6I9Tz6JySrHfwUwJKxX5eKdVcRL
 urI5FXp03C8ly6yBrOsfjr9dlWxEzMb3WmrAJNPfKajVf0ao+iuCGIJlYNaOHwTbDGrL
 0BFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797419736; x=1798024536;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KaBB7NvXEKymF1DgIh1yFlnhBLyaYRTMk3wGAguueUs=;
 b=OifBzZQdHPeJzyiNbridx2M+RjKyvyClIXY+Kbl2vQs7flRL1KzuZ0o1mU1te7HrkA
 QKJYBbeNBzln5QbYz78jl4YsXhp8N8o02m8cSWOAWZw1NScjS/mjl3HWCuXA59+yvZFe
 xQeEKjqxSVKR0n8fkMBV+nXheQkOICJ3eXFt2RjKhhNepDh77DpuW6gKuYu+qAtjalfj
 sipiFD6LaDTKLD3NgBxrXMMf8Qgu5ZVBmjHw3WlPPD/FcjUU3amr4UY5ewRULVweKLdU
 TNHdzrnsVtvv8JhLyYyOcD8bKnYM33UqXZg3n/bLp2aSfBplbQ0Kdn48R0SNOpeVnbU1
 VGhg==
X-Forwarded-Encrypted: i=1;
 AL+hErGpBZDiBRlsYSp4ViW5IypDLQwrVS9L1OkeEDc/nT9CPuuePJCSYAfSLrnT5b9dEfGWQdykKDgLukkYU0EXvcRM@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEqhHn8cH7g+wDsSiYhLbGhhBAe5ChFR5d/FZX2J9GbXotUA76F
 QzvfAzu17tJ/MSaXoj5QZX5xvWB4WSPiLKlmV/8Gfa7GRsqVVIm/QabNmIijww2HTTJp2k6KasB
 IRUrqvwcInw==
X-Gm-Gg: AZFdTZfDgcaV6x2/qWlDbXsjZmMUfY3AQI7ChTNjdjcy/HDOH4lUlLfTw/oT5KBCh/2
 c0aR70KAN9KgDfi8O8/PEQWhK4Tp0mtGf17C1af2rf5aqXp8HNhquLmSrpqbpn2hIK1XoE9DSyg
 Bn2Lpa5NI+IlPUnV51RqjK7n1kVaPbVJ3T2S9O6Az/AmAFBxjzuyuLfIRBAfooTX2QUT2r629CM
 AzAoMrXPpH4WCC3LEi1rGNOJb63RLo0KsxZ6dieQTsm/zMP8r3MXBP4PlkDWIveRcGJ6a/SjK4+
 gAaClfjou21+YAm8Mn/YV2pr1TYavYcMmof0Baolx2fgUfOW4ptHtBeNC9crrdylW9QjEeYGn/k
 yD3W1XPeQS4cCopgHqZ2moDQu47yQ+t64HT/pyd/+ttuJq3joCFmy0HnKsUojTw3tBWwDwsMsBR
 0qJypZqzM3LbGGiFunk6INOBU47i0qzvnFkO4w0RmwdtKsLYg5IPXpsii25EXn/lo5rb4rhOvaP
 MFeEGRazpYzBRHcZgpfrjfe9KRzjDLPRCoGxrCMivAYM0SGbKfipppZsYJ0skI+Yws6WjtOBCFa
 1VRYJoPrrLt04Coe6OFxSW+02MZskuPGcbQCJPmNcOFyx2jeuo42DFpvZtznHWNWKCPOIz1yHym
 uCCms2OJIuillzvI=
X-Received: by 2002:a17:90b:4acf:b0:3b4:c9f8:abce with SMTP id
 98e67ed59e1d1-3b946189117mr2135167a91.35.1797418329294; 
 Wed, 16 Dec 2026 02:52:09 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:52:08 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Date: Wed, 16 Dec 2026 03:47:32 -0700
Message-ID: <20261216105146.1375614-1-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdmyz-000000004HY-23qG
Subject: [f2fs-dev] [PATCH 0/5] statx: add STATX_PROJID to return project ID
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-xfs@vger.kernel.org, Theodore Ts'o <tytso@mit.edu>,
 linux-api@vger.kernel.org, Carlos Maiolino <cem@kernel.org>,
 Dave Chinner <david@fromorbit.com>, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, David Howells <dhowells@redhat.com>,
 Jaegeuk Kim <jaegeuk@kernel.org>, linux-fsdevel@vger.kernel.org,
 Jan Kara <jack@suse.cz>, linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ext4, f2fs and xfs keep a project ID in every inode, but the only ways
to read it are FS_IOC_FSGETXATTR on an open file or file_getattr().
Tools that scan a tree to report usage by project, or that back up and
restore project IDs, already call statx() on every file and need one
more syscall per file just for the project ID.

This series adds STATX_PROJID and stx_projid (in the unused __spare2)
and STATX_ATTR_PROJINHERIT with the same value as FS_PROJINHERIT_FL,
and wires them up in ext4, xfs and f2fs.  Overlayfs passes the value
through from the real inode with no change.

Points that reviewers may want to look at:

- The project ID is reported in the initial user namespace, as
  FS_IOC_FSGETXATTR and file_getattr() do, not mapped through the
  caller's projid_map.  Per previous comments from Dave, project IDs
  can only be changed from the initial ns, and fileattr_set_prepare()
  requires the old value be returned unchanged from other namespaces,
  so the value from statx() must match the one from those interfaces.
  Mapping it with from_kprojid_munged() would instead report 65534 for
  every file in a container with no projid_map, which is most of them.

- ext4 and f2fs return STATX_PROJID only when the filesystem has the
  project feature.  Without it the project ID is always 0 and cannot
  be changed.  XFS always has a project ID.

- The filesystems fill in stx_projid only when it is requested, like
  stx_btime.

Tested on x86_64 in a QEMU guest with a new fstests test (posted
separately to fstests@), generic/812, which passes on ext4, xfs and
f2fs with this series.  It fails on all three when stx_projid is not
copied out, and is skipped on kernels without this series.
generic/423 also passes on all three.  test-statx was checked by hand,
including from an unprivileged user namespace and through overlayfs.

The series is based on vfs-7.5.misc, which adds
STATX_ATTR_MULTIGRAIN_TIMESTAMP, and merges cleanly with vfs.all.
On mainline (v7.4-rc7) patch 1 has a one-line context conflict in
include/uapi/linux/stat.h with that change; the bit values do not
overlap.

A statx(2) man page update will follow once the patches are accepted.


Andreas Dilger (5):
  statx: add STATX_PROJID to return the project ID
  ext4: report the project ID and PROJINHERIT in statx()
  xfs: report the project ID and PROJINHERIT in statx()
  f2fs: report the project ID and PROJINHERIT in statx()
  samples/vfs: show the project ID in test-statx

 fs/ext4/inode.c           | 11 ++++++++++-
 fs/f2fs/file.c            | 11 ++++++++++-
 fs/stat.c                 |  2 ++
 fs/xfs/xfs_iops.c         | 10 +++++++++-
 include/linux/stat.h      |  5 ++++-
 include/trace/misc/fs.h   |  3 ++-
 include/uapi/linux/stat.h |  6 +++++-
 samples/vfs/test-statx.c  |  6 ++++--
 8 files changed, 46 insertions(+), 8 deletions(-)


base-commit: 2415fbf8ddc2f8585c3b1bf34768d7090366e5ef
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
