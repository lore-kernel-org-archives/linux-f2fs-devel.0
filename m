Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F490606A687
	for <linux-f2fs-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=QrS9dOq3;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=JcEAYso9;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=YJyxum35;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FseKZWwc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:MIME-Version:References:In-Reply-To:
	Message-ID:Date:To:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9yCdPsK8t1G/qP1rFYhCnjdHmCLLZr3txE3XEWNwkDc=; b=QrS9dOq3TS3uLawMV2ccqaw+Vc
	oyYRcwHkPiFgaMK2UDYaB13DmCkp0cPbVaqPo6R4nAq1Hm2ziqXT00julOS+Aw1v6drUn/GNRTy5T
	Dh8fkKARuuNetrUIwtQf3yYmcCotkINPlwJ32qNcOy57LPpr6kaC7ySkq9DizvJ4VJXs=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xcABB-0000000059l-3nDl;
	Fri, 11 Dec 2026 23:37:33 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <aalbersh@kernel.org>) id 1xcABA-0000000059W-1ikD
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=; b=JcEAYso9fuZigYJsBiKW7uDVN/
 6QwNmDeBLhwKqWPrKdQWgeqPphZNwRoRUeT7Ss3+VDbtXN6wTLBDK6j0Wt1bk4AnrJKVl9AhAhlqU
 /mMaK1Ny8Vfdp/3+tU7Eb3y5o/Nv99heRMz9onOPyN9C+JPVSnLc0WS5aOJpTvNBK2ts=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=; b=YJyxum35G+rOs+xyLPt/eyJUZC
 tdFV2MAPsF7/ImzMHVv79onF0Izim/q4OrT+IOGGKc1l+cILZVTCiM9O4tqoYLOuXLckyCI72dUtz
 EjVYvxHT6+lpnZzR4J7meMeT9OCFDR93xqGzn6FU29IwXaJWs3owdKiKHZEHB1NLY/Zw=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xcAB9-000000005Tz-31bP
 for linux-f2fs-devel@lists.sourceforge.net;
 Fri, 11 Dec 2026 23:37:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 29AFC61927;
 Fri, 11 Dec 2026 23:37:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F231F01564;
 Fri, 11 Dec 2026 23:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797032245;
 bh=ta1rc8Etu5rqHGZ7PA6qvY5qN7SAaVSAoEC5/yJjSuE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=FseKZWwcILkvN9lK29d8joUnamiQsHtrCmz+8wkx09jdwJIBxqD48d3nwvnK3dguJ
 3UGTTpNrcep+Rg5ut7YiBab6KB5amXF7LRjzSCBwWFNGyXkJ0oat2jYLiPJhZIq9q3
 6Ed0tExFAXFknqWpKxSeISldJh7treH1QbfoOnMU5NutpRSkqpK7sSQjwUZSTCIw7X
 j8NWi7//+5kmr9Tn821ohA33mOIsQ8LTTlGzYvpXCAoukvL0dBaYmkzA8Qw7o2UJv+
 DrddmG3ted8+FaFzQphVnjPvfN32MOaAsy+9kQX5R0WbwtiOSlMbPj1QFAEc6HVSsR
 Zf9qCq6/jLeSw==
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
 "linux-ext4" <linux-ext4@vger.kernel.org>,
 "linux-btrfs" <linux-btrfs@vger.kernel.org>,
 "linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
 "Eric Biggers" <ebiggers@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Carlos Maiolino" <cem@kernel.org>, "fsverity" <fsverity@lists.linux.dev>,
 "linux-xfs" <linux-xfs@vger.kernel.org>
Date: Sat, 12 Dec 2026 00:32:08 +0100
Message-ID: <20261211233232.76047-3-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xcAB9-000000005Tz-31bP
Subject: [f2fs-dev] [PATCH v22 02/26] fs: constify inode argument of
 inode_state_read_once()
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Andrey Albershteyn via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: david@fromorbit.com, Christian Brauner <brauner@kernel.org>,
 Andrey Albershteyn <aalbersh@kernel.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Constify inode parameter so that callers can pass const inode. Callers
do not need a change.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 include/linux/fs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..75626802bae9 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -880,7 +880,7 @@ struct inode {
  *
  * We hide all of it behind helpers so that we can validate consumers.
  */
-static inline enum inode_state_flags_enum inode_state_read_once(struct inode *inode)
+static inline enum inode_state_flags_enum inode_state_read_once(const struct inode *inode)
 {
 	return READ_ONCE(inode->i_state.__state);
 }
-- 
2.54.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
