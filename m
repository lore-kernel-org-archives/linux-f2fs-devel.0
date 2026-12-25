Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B969606A323
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=gP8OaPvu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=OHK6CXaY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=impu8r49;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDWv21AP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:Date:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Unsubscribe-Post:List-Owner;
	bh=5dfopqPydy6JjqOHeyxpwdlBiY+VAfWTnQspQ55LUHI=; b=gP8OaPvu6ohGb0j0CJtmzOGrER
	arTz7ib7UbynIWtWLCg+VvX6GjhbKNiXRlpOKlf2OGgx1nZJftsoqstQ/4wh89coMRC3VeC4CFCeu
	2rxMkN1jtysM6jt8L6oQU9Wzf5zwwUDjBuk8cC3XF+vBedgDengjbZpscjdrysY0pBqQ=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xh20q-000000007Dc-0WGn;
	Fri, 25 Dec 2026 09:55:00 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <vineet789thakran@gmail.com>)
 id 1xh20o-000000007DT-11pt
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 09:54:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7haOTDerveo8UEKUi6KPWYyshH3QTTBp0T/nq2bE1qk=; b=OHK6CXaY89JzPuaveCxmBQxeCL
 4qj4mXnj8yZjMFy7xvZ2Pw68yssT1/adDxEFH82J63dj2TUxFM/XUoUoZPC64lxZBjV+vVIPr9cPG
 3iJeKb5cHrWq1TzVjJQlXRgrpjTrsqncO430vhWa8h1S4hiUBTrcgcFOEHrjWsd/Hy44=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From
 :Sender:Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:
 Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
 References:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7haOTDerveo8UEKUi6KPWYyshH3QTTBp0T/nq2bE1qk=; b=impu8r49caJ5I3KHnTx8S+KVeA
 qonKvertIPk0pns+MnGAAnzZj4ip12N51RTuRFuz8+4zLipsmKwmuOJeLqptGd83YI1CjA3p69iT8
 P1tklL/9ehRpmcp351wk1yD58ezhWrCMNcb20a+lfMxlgv84ykkalT+evDjRhA1tu7bw=;
Received: from mail-dy1-f173.google.com ([74.125.82.173])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xh20n-000000001M9-3evf
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 25 Dec 2026 09:54:58 +0000
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-38ab8092b33so5493036eec.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Fri, 25 Dec 2026 01:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798192492; x=1798797292; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7haOTDerveo8UEKUi6KPWYyshH3QTTBp0T/nq2bE1qk=;
 b=uDWv21APPwbW/jqYDFAkcl+C8K9PkSMWMY6x5KacM6a0ttvpDLb66Q/azStQ4icTsf
 sKbTyC+Od5Y8EMRs4MrYoudBLgGbDf1ktii27k2903XRT9szVz0knYpw3vSPlVC+T9hC
 Br/P4nQSyqSVLQABXkM35byyDOwdLh6JHF4VqNpYYhXgztLQFumYwAc8p4CuVeH3U0g1
 CAVGlrWq3NVpVH0tnlygWWyyLfHWGRFwDGmTcZDa4+z8ZPI5OsCdQOCtoW6kjKFvNLk+
 Wf2yC0N2VZmQ3Y9JJpQCZAecj4Q6Ehe+/4nK2icwv2FiZFAOGe9R4ylvTCNcGYOY9kgw
 CV+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798192492; x=1798797292;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7haOTDerveo8UEKUi6KPWYyshH3QTTBp0T/nq2bE1qk=;
 b=XlftTN8Rmsuda434aWrNVlsbXTjsOmIgFNpsdnq+ZyW32kpexxAACq7yKTdBzAG/jI
 rYoHSwwdNX5AVmg+dhs7jCW92mOzMX0i2lLRGzLW7GMcn/YmA4QpykbD5dehS0Fm/TQH
 +NN6PVAHm6C9HFBOIH0YL7VUPRDM+RtM10PHSnJh/ZCzBssEV2/q1mpBXmzvSh/D8ivW
 Zkg2acm3lFfXAMbH3NOTEZbzK9kjixyUlKcX1mlX49NUGAwuY74WmqwIOYc7gJe/c0HB
 FFqWZHYCJBagNSuV9ehazYdcY/SAud9JM9a9kbti11sJS9B1pzAhNrIwcB45Nd7WXsfs
 RhzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGbhEIVa3DNc5fWAhd9bC1x3GKtJ84qouxQ3vem+86lu4CElCsG+kllRinizBzwszTP6MPoWx6oegWjVwXo5p8s@lists.sourceforge.net
X-Gm-Message-State: AB4q+uEmd5F4zDkpDGUqBdhVPD/VjPmJMc8lU0YmiqJPBns+AkXrnPpf
 XPxDZjORqRATxYZ0QwRYGEh2fqndKBMjRjborqlUug+plmVW59UD31tjFmjFJQ==
X-Gm-Gg: AZFdTZdNwcvClaoxSbTnaiwfMJDrk7zOVCpLcFbat2H6FAmPqhgIEwZh2M9477uybR5
 q7QczfY6LK4yZ/sJBOe1Y1PlPwIs+qcIkYk9mZHBaIC9ke9O2e1lXTrsGazdtLAqMWfjLlVv739
 fUIatm6ZiBaP9pPqNciZOYyCw2B1OhDg5QRkfLSNF3MfP1TZOhE7zasX6TjynE+3mB+CJKN34fl
 d0rJWBk7/CYCBB+T/c3KgRsGoJR3a8WAWFeoBcPrKbQsNpZ+R3ILB7svoATpalj3bkU9SSlpHaY
 U8ea9xN6LrrrTu0nUeabC5qiy/IjPsec/rlN2ydVvJbpgaGRazcIpZh7hBYgl3WPBWZr76ZT3RH
 2YK862xrmaggZ/i/hRis3TS9eHaUJiyB2LTrmoqljdoQuaXT8ByF2eSRu1Ad+4Ai1+ZKea/K0Lc
 ocI2ky/Nnx4kinGLjZL0XgKZeZIYC8VYIbzunXMCh2+kUmhXbHp5itTli6GE7LMjgrx86h1yvJU
 lC/oFgCKnoklsGF4pT6vLFtPrRPENs19EcH/bMoY+J3m+RNSB3ZlX84nKNml+xIR48D6uT/kDSZ
 Md7V5RC+QDsLfPeh55QVwYx/Rp2igWn159gPrYWio5DbS5Puw6TvO3tOGpTfmOlf1+cPyrcC9rG
 LVJrM99Y=
X-Received: by 2002:a05:7301:4195:b0:386:b894:f6dc with SMTP id
 5a478bee46e88-38b181e771cmr17124076eec.2.1798192492281; 
 Fri, 25 Dec 2026 01:54:52 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d20786ef2sm12753625eec.7.2026.12.25.01.54.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 01:54:51 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>
Date: Fri, 25 Dec 2026 09:54:36 +0000
Message-ID: <20261225095436.240008-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xh20n-000000001M9-3evf
Subject: [f2fs-dev] [PATCH 3/5] f2fs: strip file privileges on MOVE_RANGE
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

f2fs_move_file_range() exchanges the block mappings, and therefore the
contents, of two regular files without ever calling file_modified().
An ordinary write(), through f2fs_write_checks(), does call it, so a
normal write to a setuid or setgid file, or one carrying file
capabilities, strips those bits as POSIX requires; MOVE_RANGE does not,
even though it replaces the same data by swapping in blocks from an
attacker-controlled source file instead of writing them directly.

A file that is setuid or setgid, or carries capabilities, and is
writable by someone other than its owner (for example a misconfigured
or group-writable helper binary) can have its content replaced by an
unprivileged user via F2FS_IOC_MOVE_RANGE while keeping its elevated
privilege bits, letting that user's own content run with the file's
original privileges.

Fix it the same way fs/remap_range.c does for clone/dedupe: call
file_modified() on both files before any block exchange happens, while
both inodes are still locked and before f2fs_convert_inline_inode()
starts altering either one. file_in and file_out can be the same file
(moving a range within one file), so only call it once in that case.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 fs/f2fs/file.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index f79b625917634..d0d395f09c102 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -3623,6 +3623,16 @@ static int f2fs_move_file_range(struct file *file_in, loff_t pos_in,
 			!IS_ALIGNED(pos_out, F2FS_BLKSIZE(sbi)))
 		goto out_unlock;
 
+	ret = file_modified(file_in);
+	if (ret)
+		goto out_unlock;
+
+	if (file_out != file_in) {
+		ret = file_modified(file_out);
+		if (ret)
+			goto out_unlock;
+	}
+
 	ret = f2fs_convert_inline_inode(src);
 	if (ret)
 		goto out_unlock;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
