Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BF9606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OS48KwCl;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=c+XY/qKK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=PpTZqA16;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f/cPt9J8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=E7Yqo3wFs2/OWkO2Vs9EPmm9jer1+hlilJk9W5Z4QKk=; b=OS48KwClPru4VYwYO1VSH7UQPF
	AnmRWi+2brLbp6mBl5W/DpJiPVaL65jNkVZRElPg2OTJAtppdSWiYbouXxx/bBluqCfDP8g/u0WG2
	tJ9KHtFY4Z//qU0zCUtpjYZ9miQbJNLF9uRaO46mNWN8Vi4NdYAvJ8keaEqL55Yj+amY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdnfb-0000000077X-0TQa;
	Wed, 16 Dec 2026 11:59:43 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdnfa-0000000077P-3Gn7
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:59:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=; b=c+XY/qKK2iFzV43I4fzQe0SlWD
 QJdHbVBkThcq7j/wAa3Zn/xZjTCPMZQIwFVJtgXPHYKEkZGgWIY1f5GoIv3BIMK/knOsUn5ej/KoL
 fNtAEWwKxxyHArrkZh5DX+b8zefRY+JrSxpJ/kRxocb8dpjh6R6JyEu9ZFZuq8C5LZ3M=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=; b=PpTZqA16SDhqdavvzm9erDbbHl
 vrnnGMMAuqdcKz7jo9JbqpY+R/OfSbL4LZ3lI5PEFh0/H9J5wcXjlbL9KEAxjYSp6fEynYYZDIIu3
 DANaL5xkpCacEY5wIbgxTdge0IWi9y6mg8JMI1/5SAsIVfQ43174dwZgnBZfGw/AtV9U=;
Received: from mail-pg1-f182.google.com ([209.85.215.182])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdnfa-000000005au-120u
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:59:42 +0000
Received: by mail-pg1-f182.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso1218238a12.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 03:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797422376; x=1798027176;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=;
 b=f/cPt9J8VZWG4H6ZGjZyXzuPcb7vkZ1V4swGxSgzMxsdh0/IciX0fjI/dxO5dLhvcU
 MkfiJXSXr9qehJfdbfycGCMbnaZ6lWdhdOqK9fJOr0DXbmHBDL34rQFh71nhDIfwVWM2
 Hz90UZC7mjkeE/e/jSyL4f5XWFhM8XHREoz/P+6g7gRWAtA8oCxMlbghzJ5Q0l3RJk55
 Rqn4raYiIxWGwbw21ixYYcRhcySmqd9fybfEl+/1UxN3S1lHgTwaL6vTnjGE2Np2LPxb
 z1lA/oTW/5a+VHqDyY+JINC9Sjqm9yUF6EsjtepAW+M4X7spfCxA34CItSTxgWY0IK9F
 7RRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797422376; x=1798027176;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=I4mle4/EweUz0Ktb901N18CCWNLS8UTnYtiza9ZzuOI=;
 b=OGiHLZQr28eDamSoI3I3FqqfXnl5R647GfUY7vtFmp7zZxw0ybRIjOEgYjO21LRLdH
 UZ2QVfbm7rVqETg5q8OQdSXmFQBLXX4SMblNU8UG+sN0N8zNwl/1WKWZ+0IM/OD0luPd
 oDbLufcXLOsoM/OUXrUO/qrILqwtKB5RZ6JWFNJS/w3Lu0WrwFvJykx23IcIJ9FmJJrK
 /KFA7fMvAazJ1r8/5sbLchOmaxLEzoPhZGQc4ChXkOejpsN85uk5HNHSITXPETLGMbaV
 TKwpS4i2HHakNeqo/uQ4hgP2Rj2t3XBEsBjKZmGS7memsT3UXe9Hm1cj37wGvT5A+qqE
 7BFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG6XemP4fDw4DF5SEHe4JzEpRuQ8fe5GxYYmW7y0uCT6wvsgVw1q1vQkfCp/2d10b501q1XOn7YclJhEi/8dcPT@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGi6Jxau8wsikDIBWf43UE8z+lzoPchbFWl9UKPu/O7nqvD4ZCm
 55IGLnrIN5tawFZ6mHNAKNbWN7U3w8crggjCp4In20bzqo1GtRGpNM9KXEqQZLqqlkcqaCQYYbY
 PFyjjM+G7PA==
X-Gm-Gg: AZFdTZcVfe1LcZa8VaFtTJmarYmpQJOo0wbObBf3yVv265QuBMANjXo6YKXAMm2WoLm
 nRAl7Y/5MTS0KcS+EckjeGEUi4dAjPrjsr/4shpAfXx1g7rwXrolUYJPLnS8UVfGk+X7m5WIKRJ
 aeOTojatvM2ObZ3V4nz8QbRlKPq9liS/EJaPphr+ifCq+pCGZSjPfE/LQETDVNv0z5mPNkJgPfC
 ZXudv0WVLeEgm+PhkiYy82o+D+5yhYHoQxh9Uzb1CjN8wMXGknq0KEwZ2eGAQObYDy8yZX6Tztd
 mOpU3xEtT7Urfi8vjJe12b+YrZ+OZ5FSOljYxBu6pJrHdpBRHoAFrZp0wkG8qdfj+s9Hlkqi3kj
 CSD8onOiXMdJviVjkP87qXPh9yBSjiPa6k5Qbok+v9ZgsfEgLF5mBky9NmOmVKuo4B4CBR1HdFI
 PbBu8vVuaypbLx/lU8fxrKvqMt5lYNkpYna8ok0it84fKBIQCDi5pDrhlX6CJY1x5/p9aMtTg4c
 gbDQiE6Ydntx7nZkABtH4pv2lt6asRpD75Ke24LCEYblnAqQdo2LHzFXNwprcXZPKB0LtBhu12f
 QUJxHnOa6NvvmhIPPR585BYQjEXKg4XRsx4ZtCwtELBPu2goxXh5Onnh/1V+WHewgX5AP4RJLOn
 YfWjE5CpiS/0ZKJ4=
X-Received: by 2002:a05:6a00:3c89:b0:892:e080:4edb with SMTP id
 d2e1a72fcca58-8f0a3905734mr1672488b3a.60.1797418486929; 
 Wed, 16 Dec 2026 02:54:46 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef7a5ad101sm4761873b3a.53.2026.12.16.02.54.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:54:46 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: fstests@vger.kernel.org
Date: Wed, 16 Dec 2026 03:52:36 -0700
Message-ID: <20261216105434.1376465-2-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105434.1376465-1-adilger@dilger.ca>
References: <20261216105434.1376465-1-adilger@dilger.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdnfa-000000005au-120u
Subject: [f2fs-dev] [PATCH 1/2] src/stat_test: check stx_projid and
 STATX_ATTR_PROJINHERIT
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: David Howells <dhowells@redhat.com>, Christian Brauner <brauner@kernel.org>,
 Zorro Lang <zlang@kernel.org>, linux-f2fs-devel@lists.sourceforge.net,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add STATX_PROJID, stx_projid and STATX_ATTR_PROJINHERIT to statx.h,
and let stat_test check them with "stx_projid=<id>" and
"attr=[+-]projinherit".

A project ID of 0 is a valid value, so stx_projid=<id> also fails if
STATX_PROJID is not set in stx_mask.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 src/stat_test.c | 12 ++++++++++++
 src/statx.h     |  6 +++++-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/src/stat_test.c b/src/stat_test.c
index 95cfdc4f8c..de9ebccca7 100644
--- a/src/stat_test.c
+++ b/src/stat_test.c
@@ -49,6 +49,7 @@ enum fields {
 	stx_mtime_tv_nsec,
 	stx_mtime_tv_sec,
 	stx_nlink,
+	stx_projid,
 	stx_rdev_major,
 	stx_rdev_minor,
 	stx_size,
@@ -84,6 +85,7 @@ static const struct field field_list[nr__fields] = {
 	[stx_mtime_tv_nsec]	= { "stx_mtime.tv_nsec",	STATX_MTIME },
 	[stx_mtime_tv_sec]	= { "stx_mtime.tv_sec",		STATX_MTIME },
 	[stx_nlink]		= { "stx_nlink",		STATX_NLINK },
+	[stx_projid]		= { "stx_projid",		STATX_PROJID },
 	[stx_rdev_major]	= { "stx_rdev_major",		0 },
 	[stx_rdev_minor]	= { "stx_rdev_minor",		0 },
 	[stx_size]		= { "stx_size",			STATX_SIZE },
@@ -113,6 +115,7 @@ static const struct attr_name attr_list[] = {
 	{ "encrypted",	STATX_ATTR_ENCRYPTED },
 	{ "immutable",	STATX_ATTR_IMMUTABLE },
 	{ "nodump",	STATX_ATTR_NODUMP },
+	{ "projinherit", STATX_ATTR_PROJINHERIT },
 };
 
 static int attr_name_cmp(const void *_key, const void *_p)
@@ -155,6 +158,7 @@ void format(void)
 	fprintf(stderr, "\t\tencrypted -- The file is marked as encrypted\n");
 	fprintf(stderr, "\t\timmutable -- The file is marked as immutable\n");
 	fprintf(stderr, "\t\tnodump -- The file is marked as no-dump\n");
+	fprintf(stderr, "\t\tprojinherit -- New files in the dir inherit its project ID\n");
 	fprintf(stderr, "\tcmp_ref -- check that the reference file has identical stats\n");
 	fprintf(stderr, "\tref=<file> -- get reference stats from file\n");
 	fprintf(stderr, "\tstx_<field>=<val> -- statx field value check\n");
@@ -460,6 +464,7 @@ static void cmp_ref(const struct statx *stx, unsigned int mask)
 	cmp("%llu", stx_rdev_minor);
 	cmp("%llu", stx_dev_major);
 	cmp("%llu", stx_dev_minor);
+	cmp("%llu", stx_projid);
 }
 
 /*
@@ -489,6 +494,11 @@ static void check_field(const struct statx *stx, char *arg)
 	if (!field)
 		bad_arg("Field '%s' not supported\n", key);
 
+	/* A project ID of 0 is valid, so it must be marked as returned. */
+	if (field->mask_bit == STATX_PROJID)
+		check(stx->stx_mask & STATX_PROJID,
+		      "%s not returned in stx_mask 0x%x\n", key, stx->stx_mask);
+
 	/* Read the stat information specified by the key. */
 	switch ((enum fields)(field - field_list)) {
 	case stx_mask:		uval = stx->stx_mask;		break;
@@ -506,6 +516,7 @@ static void check_field(const struct statx *stx, char *arg)
 	case stx_rdev_minor:	uval = stx->stx_rdev_minor;	break;
 	case stx_dev_major:	uval = stx->stx_dev_major;	break;
 	case stx_dev_minor:	uval = stx->stx_dev_minor;	break;
+	case stx_projid:	uval = stx->stx_projid;		break;
 
 	case stx_atime_tv_sec:	sval = stx->stx_atime.tv_sec;	break;
 	case stx_atime_tv_nsec:	sval = stx->stx_atime.tv_nsec;	break;
@@ -562,6 +573,7 @@ static void check_field(const struct statx *stx, char *arg)
 	case stx_rdev_minor:
 	case stx_dev_major:
 	case stx_dev_minor:
+	case stx_projid:
 		ucheck = strtoull(val, &p, 0);
 		if (*p)
 			bad_arg("Field '%s' requires unsigned integer\n", key);
diff --git a/src/statx.h b/src/statx.h
index 0a27bf030b..41b2197568 100644
--- a/src/statx.h
+++ b/src/statx.h
@@ -181,7 +181,9 @@ struct statx {
 
 	/* Optimised max atomic write unit in bytes */
 	__u32	stx_atomic_write_unit_max_opt;
-	__u32	__spare2[1];
+
+	/* Project ID, used for project quota */
+	__u32	stx_projid;
 
 	/* 0xc0 */
 	__u64	__spare3[8];	/* Spare space for future expansion */
@@ -216,6 +218,7 @@ struct statx {
 #define STATX_SUBVOL		0x00008000U	/* Want/got stx_subvol */
 #define STATX_WRITE_ATOMIC	0x00010000U	/* Want/got atomic_write_* fields */
 #define STATX_DIO_READ_ALIGN	0x00020000U	/* Want/got dio read alignment info */
+#define STATX_PROJID		0x00040000U	/* Want/got stx_projid */
 
 #define STATX__RESERVED		0x80000000U	/* Reserved for future struct statx expansion */
 
@@ -252,6 +255,7 @@ struct statx {
 #define STATX_ATTR_VERITY		0x00100000 /* [I] Verity protected file */
 #define STATX_ATTR_DAX			0x00200000 /* File is currently in DAX state */
 #define STATX_ATTR_WRITE_ATOMIC		0x00400000 /* File supports atomic write operations */
+#define STATX_ATTR_PROJINHERIT		0x20000000 /* [I] Dir: new files inherit project ID */
 
 static inline
 int xfstests_statx(int dfd, const char *filename, unsigned flags,
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
