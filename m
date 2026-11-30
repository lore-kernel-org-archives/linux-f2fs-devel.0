Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC0CB606A329
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=On0o2ls3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=hXzo1z6Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=CTPbhFOj;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFbXIUm4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C3S3r37YH5EWJttaSlXAqqjdZ8CwkAT1qYVDbUaRzI4=; b=On0o2ls3jJoOvELaxAwbG2bRkE
	q03ZcJvg92Wi6//u/kD4X+TIr2OQ3Cjoy4APNTcSS8fjo8dNsxIBnLugqeWBW3P9fm8QUQUvLjAYF
	P6+uXIccvwwqyW2b0Wp3OMCUOGQ2JRYXUbSeyLT0mpOTr5Dye6GsqPKXBo0sMURbQ3e8=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xXzAw-0000000061n-2c7c;
	Mon, 30 Nov 2026 11:04:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <asj@kernel.org>) id 1xXzAv-0000000061H-2a7P
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:04:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:MIME-Version
 :References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G6QYBPBjpTHvD8iY/FB7OdFlNR/q5vv/zBXmcSxKHWI=; b=hXzo1z6YOf30nXEWtU6jO5e/Hr
 228bP2InpvlG629LTOYmUnOdpCLkZU/AWgzrykUgHBZou/mOMBSqqeC51JC712E728w29njeZnhTj
 MrFCKcblxbnsztA0P53ZXPM4TsWmI7ZuTK82RMfsmrFJVv1W8PX1KHB7zfXnlaxiuVN0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=G6QYBPBjpTHvD8iY/FB7OdFlNR/q5vv/zBXmcSxKHWI=; b=CTPbhFOjmbpZsPmG3KNvDbN24S
 4hmhEDmuAvRUXw5CNB3OQetoN4di0pZNu1Qrw5JbmBLTSWDpk9OnK9N5pov55Xmjw/usAdTlxwADj
 iaYnqvpMEQAXMMpBJxxFDZ+AIECzRmAFkfVYwlhzeDSYWPorso5NWUXIwtxHg3wHfKOI=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xXzAv-000000000hp-0YSJ
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 11:04:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 72696605E7
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 11:03:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C2421F0093A;
 Mon, 30 Nov 2026 11:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796036635;
 bh=G6QYBPBjpTHvD8iY/FB7OdFlNR/q5vv/zBXmcSxKHWI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=AFbXIUm47dz1J96BnmyazOYF0jOWX6BDy5b4yX8MWi64heQf9Xdn2+8xbTOQed0If
 LouQuaGZRNWQTWnzWIpJc1Czja6sWaEN1XS7ljPBCj6FCG7P2FL0OszgzNHWGwX17Q
 gT/70I8FqAgA5x23KA+RotqTpjFbcTAJs83wCMDaBVA7EIO1pL/H0+sYA29ObPHO9H
 lSxbRTahF+koaJ3QnDxkiovSMyW4cg7bjQSwpPXGJAKcw4SUR8tskXdou6UG2Tu8pf
 klzrOSTHN1/4XHLhTYacUdZe5j4fN7cCNA+jHAqvsr5/+0Jui5udSk9zrMzIr+WXX2
 h1mmC43utdWDg==
To: fstests@vger.kernel.org
Date: Mon, 30 Nov 2026 19:03:09 +0800
Message-ID: <20261130-f_fsid-v2-7-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xXzAv-000000000hp-0YSJ
Subject: [f2fs-dev] [PATCH v2 07/20] fstests: add SEMANAGE_PROG
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Anand Jain via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Anand Jain <asj@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org, zlang@kernel.org,
 linux-btrfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Define `SEMANAGE_PROG` for an upcoming test case that uses `semanage(8)`.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/common/config b/common/config
index 76b43b8c6ad9..e8fecc168e5a 100644
--- a/common/config
+++ b/common/config
@@ -243,6 +243,7 @@ export PARTED_PROG="$(type -P parted)"
 export XFS_PROPERTY_PROG="$(type -P xfs_property)"
 export FSCRYPTCTL_PROG="$(type -P fscryptctl)"
 export FSNOTIFYWAIT_PROG="$(type -P fsnotifywait)"
+export SEMANAGE_PROG="$(type -P semanage)"
 
 # udev wait functions.
 #

-- 
2.43.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
