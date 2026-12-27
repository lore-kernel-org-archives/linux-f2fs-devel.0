Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB9AC606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sun, 27 Dec 2026 09:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=ERx5YirR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=l+EP0Pqh;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=MrnkpDip;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PwAlwn7s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=6e6wyonx20pQcTa3tBzBWWwgnu89HsyEQgx9fyZOJLY=; b=ERx5YirRfGFJu92q4H6gESqt5S
	hH6kKCGqzQVBcvxPAQhlhB8s+xplIuQxV0i251AKRAICeZz1OLHynOpnGL2fL9flp/8EHu1uT8gQJ
	WBxEW80qTojFstdRcOedyRIdSXbb00RKSUh0jAqL7lbALyDMD0xYuFclGAaNDRcTzWEI=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhkbe-0000000078c-3R0h;
	Sun, 27 Dec 2026 09:31:58 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <yinshibai114@gmail.com>) id 1xhkbV-0000000078N-162l
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 09:31:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V6dDENrhOdh+KYP32XAJNKAbn3892wDHiuod+cqVjrw=; b=l+EP0Pqho0xm6/2/v95em1tC5D
 IvBf5OwPVVWFrP/cthFn1KN8D4C8LfVrZ2zlJV8avLljN74nPHO+jo5+6o+UYq4w5VNiUXKnRaBQL
 pkKY4zHCkdOQgHvidkYLAVDdwOZD1bBk9i5Ib2Gl15uyNza1MCpwKqsNgW0iiLiU29fk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:
 Subject:Cc:To:From:Sender:Reply-To:Content-ID:Content-Description:Resent-Date
 :Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V6dDENrhOdh+KYP32XAJNKAbn3892wDHiuod+cqVjrw=; b=MrnkpDipOBXDXT5cXPeG9KAl3A
 ITZBBu7fhhoEyCPHMBSNZjCbGo9hMM7jadqs4h+rfSpXbtvHAGjlM0nCZs+q/i5kUCNTmK5FvNUtX
 AQnvp6v66mL6OGER7hj4+aFhNdyv80mW0GfkpmX01J2MuEadnRUlEMAqPAUsWm4VP/CE=;
Received: from mail-pf1-f169.google.com ([209.85.210.169])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhkbU-000000008HQ-2mrV
 for linux-f2fs-devel@lists.sourceforge.net;
 Sun, 27 Dec 2026 09:31:49 +0000
Received: by mail-pf1-f169.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so2981770b3a.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 27 Dec 2026 01:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798363903; x=1798968703; darn=lists.sourceforge.net;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=V6dDENrhOdh+KYP32XAJNKAbn3892wDHiuod+cqVjrw=;
 b=PwAlwn7s1BASOPUUZ8NsHa1oFmoocbtowHVzVDqGsbFeHIFsTd+8cxLsvdgA8t9l3/
 of78AzHpoiH0BjVan3Kf6kMEj/0+zSjD3BoEAKt+DhAznb1HqjdMVQ4Yqsdk+he/hWO8
 QeIOpbdv1CbUv9zL2reWhwTOr0/9LX0978SiKSwfco1y2cXDKeUgvWRLh0GCFhrOVGBg
 fFkqzWf4SFL9QkdFm3xSlM02AZ4dEkhVaXFAgkRW6rfYMhJxbHyup/TW/dznZ+6R4UcF
 YH5Ab/ygiQFCnAPsaS3P0CwZKMnro0GLIgpZt7pEdPm/7XxUhMN+T++sp/GDfrMnOnqX
 kb/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798363903; x=1798968703;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=V6dDENrhOdh+KYP32XAJNKAbn3892wDHiuod+cqVjrw=;
 b=pInRII/ezayFiqcATAjbn0PXEgcypFzu75PyPCMySvAE/XbZexYztdtG2M71cW0e/Q
 BCjdBhwEKQwGCbk1rzUGXmgCLwUpEbY5V8aD5sZrP2/wJvPChX400b9QDOCR8k11VUkk
 uec1SzGi3i82+4CXsrqSF4TKVkTT6q2eJ0QXAL1cAmQet/A6DpuVPlrSCO9WjLI+wKwK
 UjgQUF+WnyTRcdOT6oC2XRl4nnj5pUu562+lOYUqmIsFq5Vnd7+R+VTpdqb+9yyQwAFT
 7ZMLOdo8ILWOZkmx9hQwjxuDyCCyxFVor1UW8IfPkkU6fBYJi5Lsm9VS3wtj/5q6h59n
 U+Xw==
X-Gm-Message-State: AB4q+uFokjEEt/JtEsO261UI1MDQTyyIYPavjMXpcJBR9LC16MMax5Kp
 OCkN+dxhoEpqZbs3f1bXojU23lZxUTxjFz5PbiUUYleiORphxcipXKro
X-Gm-Gg: AZFdTZfoPzPa7Ef4kbIqnfXq9yPDcpTdRgmbM3FXy/hErmPI4dqVqufRF0VMmkShD8h
 bFND0W+LWBgj+UpTPZctaKBASRIrMO+HqfX5U9LbUbSRRto33m5YTz9X3zAv2m98Oin46dFWAXY
 Rk72w/EaLg2Nhna58sR1L/Ne0EVtg4v11NiHdSGamGlPviLpSZcial9yN2irRxdeRNnEB7dS/UH
 gaDDAD+l/n4owElu0YKnEp+wsEHaETdIubqtwxRqisLIGSsuQYLMpRw83L3Wr7iHDT25Jc6M1bv
 7Lj2PxlYhd670gk8Bu/CIG9ABz+1CkTcCS91OfYnLzUz7kA+//ulnpBOzopfoJJ+me0rmmjdS1y
 QY+v6GYEwNQyEft+31GsbtcFRLNu8I6TuRSqYuXUnC9nSxaPjlAqlO2GjPOJb0fuXh4/YyFBOCV
 bEca5UVwb05BN2IOUSw5mIGzwsbvzppHsvt0BJDydPfLslWVqHQNbJwgm4gz5RhwWPSFCtHMOGk
 GdWoNkOW7dtwsNOr21Ks+AXhNdyIz2vU92J8FbVSh7y1Xm/aO85CSiRuvzvW/WuwZQ/DVG995fY
 07IQq8/LfRl/M5NeaErxy+7yXQEeLmlkj+8aOu/61EpzHiPqywyBZ8pL3g==
X-Received: by 2002:a05:6a00:9095:b0:8f2:2cad:1d10 with SMTP id
 d2e1a72fcca58-8f274dd335emr14316983b3a.14.1798363902890; 
 Sun, 27 Dec 2026 01:31:42 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24623bcfasm17800658b3a.18.2026.12.27.01.31.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 01:31:42 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Date: Sun, 27 Dec 2026 17:31:24 +0800
Message-ID: <179836388405.35864.16810262343044717981@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xhkbU-000000008HQ-2mrV
Subject: [f2fs-dev] [PATCH] f2fs: initialize io_sleep_time when
 current->delays is NULL
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com,
 linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs
rwsemphore") added get_lock_elapsed_time(), which records ts->io_sleep_time
under CONFIG_TASK_DELAY_ACCT only when current->delays is non-NULL.

When task delay accounting is disabled (the default, when delayacct is not
passed on the kernel command line and kernel.task_delayacct is 0),
delayacct_tsk_init() leaves current->delays NULL. As a result,
get_lock_elapsed_time() leaves io_sleep_time uninitialized for both lc->ts
(declared on the stack in callers such as __f2fs_build_free_nids()) and the
stack-local tts in trace_lock_elapsed_time_end().

When the f2fs:f2fs_lock_elapsed_time tracepoint is enabled and a lock hold
exceeds sbi->max_lock_elapsed_time, trace_lock_elapsed_time_end() computes
io_sleep_time (and potentially other_time) from those uninitialized values
and passes them to trace_f2fs_lock_elapsed_time(), causing bogus trace
output and triggering a KMSAN uninit-value report.

Zero ts->io_sleep_time when current->delays is NULL.

Fixes: 79b3cebc70fc ("f2fs: add lock elapsed time trace facility for f2fs rwsemphore")
Reported-by: syzbot+026667137bdee0b9e030@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/35e9d2ab-ed29-4b49-80e6-09ad44fb25c8@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the KMSAN uninit-value report and corrupted trace output in
QEMU x86_64 using the syzbot C reproducer, writing the fix and changelog,
and verifying the patch before and after the change.

 fs/f2fs/checkpoint.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/f2fs/checkpoint.c b/fs/f2fs/checkpoint.c
index 5c5b45d3c..de80e9b40 100644
--- a/fs/f2fs/checkpoint.c
+++ b/fs/f2fs/checkpoint.c
@@ -36,6 +36,8 @@ static inline void get_lock_elapsed_time(struct f2fs_time_stat *ts)
 #ifdef CONFIG_TASK_DELAY_ACCT
 	if (current->delays)
 		ts->io_sleep_time = current->delays->blkio_delay;
+	else
+		ts->io_sleep_time = 0;
 #endif
 }
 

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
