Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A52F606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mi9jmHjC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=fGvg2/Yq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=j4UeY1PJ;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WMFWgsLb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=DSH5dAu/syvxIwumavRVJysSHns+6DjrK0VzuqbLG2Q=; b=mi9jmHjCCZIg1OwwuJOm+240Ld
	W6zvIefrl8dTCd3DdswCOZzoKhXfd3A1VdxMKu8v8WMxubWB/+vL1ymEASHVNwN9X2HJxuFlQpOug
	BVnXhZbqjkAFIAfQJDDRBIjV0NKZGoJ5fG/Eiyit6LhPr36u46pHcuWnTPCOXxgGABxk=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdmzO-0000000089U-0ccf;
	Wed, 16 Dec 2026 11:16:06 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdmzM-0000000089N-1jJ1
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:16:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=; b=fGvg2/Yq8r1zQ8KXYnMsgnxHzc
 rAus2OjvMEfcnUxwB+ZI7/kSkORM2ijkmeM+rxson3YYemamWInCGeh1Uk6SmDUuWSW28JlFNxBpi
 0Tnp9n1T08jrbJyRQMxgLmg9seVIbbazQHouBKrNkL28k0UjVSkUWdyHpvVYZMT95KIk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=; b=j4UeY1PJJeYeChEqNndUoSRb0M
 uraO0+biq7R/a4mccM7IfH74F17W0IQic62N77KWa43nCdWOle0z611sHxguTBYAYSMU4gdzKrOUE
 kl9qLIW/PCIEntYkqNGWMiIP/Z69B8BhOURBR4IPnZb+rJFS5l9v8A2EtZUxgCaN1V8w=;
Received: from mail-oa1-f44.google.com ([209.85.160.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdmzK-000000003os-3exb
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:16:04 +0000
Received: by mail-oa1-f44.google.com with SMTP id
 586e51a60fabf-4ada9579947so1111480fac.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 03:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797419757; x=1798024557;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
 b=WMFWgsLboJxsUlapgmpA8BIsbuaQORVs3+oHMi+w5b47neP3V7WO8OHAbEFbm8WWyt
 n9FsKeCRMI/i2waDmTZBL9Mfckdl6xd/vSHFkhDz3NpaTzkFXNDgXF0LOARa3mMRmQP6
 3uFJX+q/NnVPMhKS6mYgQeSYZhNNAMyH+7ShjP5eGgBSfD8MR+c0l23bwQ8dUOC0dOk8
 JOz9aKLiAHC99jQdfSvatKqYIv4aGpEXICCcs2a7Qmws42Y0YSdoAB78VHxkAmRDnD5h
 wLHzQUhAZNth0UbXq1D6J1MXdxKCbF6RuxNk23XBg0u+NrmAFXqKm5Tn/CtTEMD2U0L9
 2X6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797419757; x=1798024557;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
 b=kfCIc1pCH/PUFJNrIA4cT9M+ECRi/4ktcHJ82G/FN3K/DTSvFGKziK35ewhZM8ggz6
 gzHU2hzb2uE/8+uaqCc3kuKiSdNEI2XoKlgaqXy806ACw2idN6Zmn5DTSQP61y4Dimgb
 UJ0tBrIfUd/nKQjhYRUbLG8QHo1XN2N6AErfg187bUItdV4iFWixKyf8rTsvQLkt4b8B
 2y3W119vwijvMzPpdDIPvUeI1PU8zwHyhzbTgrrZEJAAiJDoBSHtf9B1Nw3UdteJ2hDY
 3DCgc5XnlOHE6WNW88LL4nm+5mKDqhTZlQKfV0GE3rliDV40ACmEJDhs7SCytdV428J2
 /GZw==
X-Forwarded-Encrypted: i=1;
 AL+hErEOTGXGweTc4R4m0n3XYOI/NAt6mK0s8+a/u0JCTiL3jopsiFWUmYrLWZbScM0uLOSgLkU1E2WiEWdQFk0TcrND@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGPa5kBn/gx3PCyZUW2iAXNUQkCAI3w4SoL0yUqtoo6jPrH8uiC
 53AXt6fW4HWpt0SgIsIm6RmFppdajAtAoQKIEzFR1+bQwAgtLIz/qosvHZ9NZUMiqvRTjqu7QW6
 X9IAQtl4yZw==
X-Gm-Gg: AZFdTZfvMMZzMpmR5v/dnmpE+ZqHnniiubAtIEgXTECmfb4PxHkuQqM7w0VEJXI8iHv
 D1nVCfGhc0ma0S4rV8iIry26xuRg94mhu7EmjxoUBfr13QkUhF0yjaMRjPZyY4R0f4vXLhpnWTE
 4qYRXyz6Lq8dVSTmlJp9UmKrqfzc3muvDocIRB7S4vBM69OS0e0Vf/hUfYGu0x/LAHmovJ+gR79
 lulsNqkQ/UJvtj8zmDE2o2/v0r/sJ4iXk0u38Rgk5Y6+HlQrqtCI+6Mv9nDbeV695nt7C5hFC2H
 W3PZ8bKewp2riT9H1LvZyw4V3p8C8VUYxZslBh7MMbqkSXZ7jwHDjka4TNjYilivPNi2HRtpkf1
 lKuF5f9PVcfHFENdWvWjzASXZ8u0pYOVxiITEuoivAOWSu9d8g5Trhn1GMsX+t2vBzAweG7Bops
 OKpoG7LlgiLmpG3X2PvOD579apGSdiPSdRTPgDpU8T0JW35Ku9LRoNwAyLL/GF33pBwUtaf2GaC
 Ev4+SrwgVrBcZ6NjQzx7CGlyuzJ5OUwsYQTzs5RC5k6eh6A86PI6XuboIYfEvmlMd67ZkKGpsMm
 //0uawyF6F66W7Fl5QcdnqHi90e0HqgfK35/2FN4bhdBZeuedLlGO++3JNXHg//vhFT4Bw6pyam
 hEINBcXONVknP7Wc=
X-Received: by 2002:a17:90b:3850:b0:3b4:12a9:2dc with SMTP id
 98e67ed59e1d1-3b94c74275amr1552901a91.8.1797418340264; 
 Wed, 16 Dec 2026 02:52:20 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:52:19 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Date: Wed, 16 Dec 2026 03:47:36 -0700
Message-ID: <20261216105146.1375614-5-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdmzK-000000003os-3exb
Subject: [f2fs-dev] [PATCH 4/5] f2fs: report the project ID and PROJINHERIT
 in statx()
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the inode project ID for STATX_PROJID when the filesystem has
the project_quota feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project_quota feature every inode has the default project
ID 0, which cannot be changed, so STATX_PROJID is not returned in that
case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/f2fs/file.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2c0f50833..6bf9cee444 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1060,6 +1060,12 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = fi->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    f2fs_sb_has_project_quota(F2FS_I_SB(inode))) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = fi->i_projid;
+	}
+
 	/*
 	 * Return the DIO alignment restrictions if requested.
 	 *
@@ -1087,12 +1093,15 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & F2FS_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & F2FS_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_APPEND |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
