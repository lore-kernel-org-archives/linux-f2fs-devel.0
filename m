Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EFD606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:18:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aI47hScq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JimPpSJy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=JfDdcLTm;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=dvLJ+hn6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=twJqhRDG16hdJulz7fcsxzGFK8IAB3prMkUJZWMTwfU=; b=aI47hScqX+B/W4tAvVlU7jNGd7
	vohLEb/S8r45IyQ8nvhfDnxqZVwPANZdM/Ug1sO4JRpqfzmfStzpeai9jUUDrdTQhxmKAhMsTIsLF
	Jh/be2rRmuHXzfEd00DNyPvDYRDfopInAOdQWB4o+X5mC42xkfIOHUxdyQUkaiPH9ulQ=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdn1o-000000002E6-026O;
	Wed, 16 Dec 2026 11:18:36 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdn1m-000000002Dx-0ykj
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:18:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=; b=JimPpSJy7hWaJCLu88GRF5dqdb
 TPKg07baefuzkWj6oKJ3TmXb0n8NzYh9iZvoafxqy7JPYDPLQ4WGqQp8357kz4jKS1DnZVvfc/W3J
 wQmG23RRLB8xVHv/4cJlC/bwomBazAU+extewb4/boYseh9wykisXHu/eAZ7mKdKELsI=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=; b=JfDdcLTmV0SlMkdWrSxkZjdo6/
 yA3TGjCf3zgMTd1cxL2NpcJ9efhI/hE2RAnA56oy6TSrBhYrtOOJYKo/K8rjn/X3Iu9aiTKRnz0OT
 E8n8ebYfF/kRfHzYdaB9wbX9qVjDt1YteeTih1uCCclqFp1TnCthteFj/vJFYTaJYmNM=;
Received: from mail-dl1-f51.google.com ([74.125.82.51])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdn1l-000000004Nx-3WJC
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:18:34 +0000
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-1a2af4c8d00so3360621c88.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 03:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797419908; x=1798024708;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
 b=dvLJ+hn6MBi5W6VYo/DW3h1nyG9KpFRTWXzPpaU9qmb/4NyxjFIKN50+5KybQgzZw+
 2O9dI93IkNPt/lXVYTFc+a5ZOHrNKw51CbzDP1wRdY+QWKPnP+npvR9rkmnz0/1OFBka
 fFNp/8TOu814/LIMhj8+GMCCAFurK2uIVtlfKr70kFTjPB0lySOU5Pua2CcX1BWf3ibx
 BokihbHqs/JnQNfreMUb4fACFBNrKZpdZInKQlw4EViUY8At/ZmjZMsUo0nK6Nsj9T4P
 7IBbva+4ncnGboGq38D9TQJnElAP+BZurjS0f2P7WnBm/2gXlEReHstTrJf1dVys0wrw
 X1lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797419908; x=1798024708;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
 b=0qrqGP5HVutmD5RVV1pLo4iV1BzEjidS4nXIXY8uAM1yBuhR0mGUfA21XGQph8zpbE
 1+eApAVT/0ETCGvQ+NDPjZWfexWrlBarhNdbeJLz5GVgMfJfEVcMW/drpLPQ87ibCQHn
 FGvqyoB6GRtJxwzwF9hjWZoVxCnSrogFKBQKQrsCxsa/yMHdxeXXA+7GlS/GizgZLMyV
 ZFoFW/D4GkeNHJiwm3vP35ZDNdN3osoxxUIGS3H/GRyIg5wlfFAuCdpWCYXrlW8qgg7U
 LMooCbiZwIrsbaojvkonmi3Zu44t0TIzENdMxntYI+midMTH4vsgzveOiV5QJcvCME6a
 AKKg==
X-Forwarded-Encrypted: i=1;
 AL+hErELn8ANg653IdQKEtEQjyVhkY03gm/NuNPWHKxpaW7Q9T0z67CJ7OHDCL6ko+hTZ3hTFvzmcQvFtHR7+JM/uLWL@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHb7uvkPgmuSviW9W4woKk3v82gQU/ibEvkEZFI5mTsQQfYibMu
 yj4bjlNCA15O/beIhRXIj2ICI/Vv74c0cvQpxmXZYiaXdWR62vGPyBR6lT9IRqpar1Y+p+upwFq
 mok+anEVzjQ==
X-Gm-Gg: AZFdTZfjeGi4xJ2sY3vSINgv1HNuL6MQ28+jP231+wGbI5tzLjwoFOEM+wiTqxBc2AV
 8BaAv5aGbYR7ggVwuxAwwCKxwQho0RR+tERZ8VhpTpPeIUjbNdsGVXV/ay1TKEJai1YeuMsIfzN
 llhvUhf4Rix+fBqbfWXY8C4yw7Knsqk3tRXjQp9eGIcEuwec9Tvx3yrCuknHUWJj7OlIL2VDcnI
 G20KgleNsBVkikXrj1eDSxLX0s45kypvi0OhIfPhKk+MOwhE6f7pGNIZM9eidamM/n17XB17U56
 L5g71Ysqcj11rz6QVHRMEM+lHGhfpR77do0o56MNjbZ2YT2DaBwWvXJigk6mFxKyJo/8PX/0mZB
 WCH+pq3yj5vaeSeFKeAyRWzGUQASvfZTJFsKHaKRtE+vK9J81TOSv/Ib819w7fbCp3m8vnV+xKZ
 LoM3VXyiH7XJ6jhtPS4ynVj+YOxYYHzYqeaFJvJWndx3Boc0xxuAotXDtdlWXpVEI54qxARxuS8
 W1BQzAwOk9Su3FRk2Vj0kTpiNjFHzyOf6hWsBrDa3+z/QPMCV1MEdXQRSQaKUc+kFOkEzenxTDo
 f9gnkgXt2B88uIJVDS7Ouz0R5LK+K3va8HrmienWscoPWo6ziAVVEtsvADpJzdlwEjctwAvsf2X
 5YfzN1XcJurMHVbU=
X-Received: by 2002:a17:90b:4c81:b0:3b5:35eb:5e9d with SMTP id
 98e67ed59e1d1-3b94c7732admr1533255a91.3.1797418341559; 
 Wed, 16 Dec 2026 02:52:21 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:52:21 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Date: Wed, 16 Dec 2026 03:47:37 -0700
Message-ID: <20261216105146.1375614-6-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdn1l-000000004Nx-3WJC
Subject: [f2fs-dev] [PATCH 5/5] samples/vfs: show the project ID in
 test-statx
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

Request STATX_PROJID and print the project ID when the filesystem
returns it.  Show STATX_ATTR_PROJINHERIT as 'P' in the attributes,
the same letter that lsattr uses for this flag.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 samples/vfs/test-statx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/samples/vfs/test-statx.c b/samples/vfs/test-statx.c
index 424a6fa157..148ce814cb 100644
--- a/samples/vfs/test-statx.c
+++ b/samples/vfs/test-statx.c
@@ -143,6 +143,8 @@ static void dump_statx(struct statx *stx)
 		printf("Uid: %5d   ", stx->stx_uid);
 	if (stx->stx_mask & STATX_GID)
 		printf("Gid: %5d\n", stx->stx_gid);
+	if (stx->stx_mask & STATX_PROJID)
+		printf("Project: %u\n", stx->stx_projid);
 
 	if (stx->stx_mask & STATX_ATIME)
 		print_time("Access: ", &stx->stx_atime);
@@ -163,7 +165,7 @@ static void dump_statx(struct statx *stx)
 			"????????"	/* 55-48 */
 			"????????"	/* 47-40 */
 			"????????"	/* 39-32 */
-			"????????"	/* 31-24	0x00000000-ff000000 */
+			"??P?????"	/* 31-24	0x00000000-ff000000 */
 			"????????"	/* 23-16	0x00000000-00ff0000 */
 			"???me???"	/* 15- 8	0x00000000-0000ff00 */
 			"?dai?c??"	/*  7- 0	0x00000000-000000ff */
@@ -224,7 +226,7 @@ int main(int argc, char **argv)
 	struct statx stx;
 	int ret, raw = 0, atflag = AT_SYMLINK_NOFOLLOW;
 
-	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME;
+	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME | STATX_PROJID;
 
 	for (argv++; *argv; argv++) {
 		if (strcmp(*argv, "-F") == 0) {
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
