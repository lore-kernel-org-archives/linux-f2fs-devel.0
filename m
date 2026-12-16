Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55CE6606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=kQaw00hP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=CGRQmvOS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=k0/NSZk0;
	dkim=neutral header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iOYBTOoK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Yt2cJB1YlK/DR3BBb6XDFvDeutba1nN+s+SPCOK0b1k=; b=kQaw00hPypm4WNCd6fuFh/pYk6
	c8qIJKnqA2h8oqG+Tia8XSXBiooJxgbMedHJoyU58RrIz83X78wy5s0Zjpz88F+h7YcgHdp85ux1z
	Ym8bkWXqSIz9+kO6ifDS15hUWVODe9A4vs/BhytZnChCfabjQ1ekScTpJwGi3a5Z1l5Y=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xdmyM-00000000226-2Pzr;
	Wed, 16 Dec 2026 11:15:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <adilger@dilger.ca>) id 1xdmyK-0000000021D-1wNP
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:15:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=; b=CGRQmvOS9BXBYKsQGXHTHv2p4x
 bucwCavPKVmTC+0+wlOOezmrzczkXMfn3yyWHICqRx+8A0x07ipMrb2QA0GAorVtCrfuvxf8F7w5F
 U8LT/ufVz9alXCUOI6J9kEJU22vJRuXiBVJpbz3KFNLAsB85FZ24Ufgk2XWWJ0VwksPg=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:
 Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=; b=k0/NSZk0CzCT7OuUjNVwqQPs/L
 dZ5u9nHDqNbThLAZ4jnBXmckdkIPZnaT/BvtAqyw99lESO/rKyw1TsIZXEi8Qe3Si36sHyyvbO4aM
 UK1AnV6d52hRkpGCoGvOoKR5r2pzlFsEYZ/EPJXLK+nfUZGTxTZHrEYBxaI037VBD13k=;
Received: from mail-dl1-f47.google.com ([74.125.82.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xdmyJ-000000003mj-3b1u
 for linux-f2fs-devel@lists.sourceforge.net;
 Wed, 16 Dec 2026 11:15:00 +0000
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1b5d5f5a5adso2388568c88.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Wed, 16 Dec 2026 03:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797419694; x=1798024494;
 darn=lists.sourceforge.net; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
 b=iOYBTOoK/RmJ0bj218vkuyALeHB8MQQStEjHcPSI1RwZWGRXV2ahgyWg9xrN3LEXZA
 duYKqTvCcLZxp6WT9KZADSSFQcqAeS14YtzDFHOU+NOdMfymV2nHAcS51Jv7hrlNQmjm
 P/x/RKAnC6Ekx9sbsGJNsOakXHYapY/GjxMC+ePgjQvlLSv8QmhMruKzC38HX84Rh9EU
 QzKbpYsd67eirfuda9z/l4dvZ5tgUUeQDl4sqLJWb/4dBYor1a40ZMrILoxGAs0TCcRM
 vWbLAvo+bEZ6MJll1m3B/u1osCItLPrFZgCJSqpNP7s4hG1bcUtPuDB1rs1k8Mi3tiaG
 8h3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797419694; x=1798024494;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
 b=tBhQQDtYkP93QLCTk4vH8Vc20hJ+cBq81vFoUNe3ka4oSKhV9G8AiYUdo+D+mrj285
 uI49/rByiHzEYPKaQMEoCWeZq4+43fIab/ususr5Ti/NnTKQ0/wMZjKaRzzKk5igSWzO
 U4VdaYmnQVj23EiQtwsVSM11EtylaOwoaVo+ACXJZXE+aKjmt4Bwcb4YWcshGzFK0RM0
 98d3BuAlPRIWoNupgf52m5k3YNLT2RpCAYyfaszyyWuvrDsAA45RooY/by+NnMHSAikE
 8aCMRRHnOApUEgpZnzPjUQ3eB481ooo83uQsCH4Jzc4rmTPWGKKspijnHsIAS9LwyO43
 H9GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHRSsxnLGMMdod2uSPzhNOWH+cEcMv/XYltu/XfD9tnuCLxisBo7VmSIvpk4AAxs6EL2RHaDtcuLaE+Ki8F0g13@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGmdcXKIMcpfbt9AE6Yplw/QOT8h2XTH1T5NFPydFfktvfpIJZt
 GpiALKyDSf9cv09v5Jk8ohEVTDrP2KNDCzsAIiLDS28O1+myVjScK2MoUMdijHVPTl9nCYrAIYK
 o8iS98Gf6vw==
X-Gm-Gg: AZFdTZdlOv71FzsC70pp5nJNoNpip8Qqij74hlmrVU4dhW3jVBjaqFyTjgvouG0DL7o
 alO2K44yWUMCFt0W0XaCLogRW7JHyfBWz1YHJmWmYRaAFTiR3QbUmQgBcjPuJazrtSvgmrkkgpr
 J6AZz4bt18/eaB4z4uU7J8ICZs1kBxYeqkEPvJT8dpsTHIeqSyt77kEqUildraB9if5u/QmmzhD
 Z3tWmxJAp4+1WZKVg9z3/KbNEDmr51I7Lr6oC5Ufzr5CM5bo2HkjXtEuZv6sH5cyAgjVUPBHV+i
 jwV3KvmyjDWFD9dUqHl1aAtmPydSsLizVGMJA9f1CvbRb3V+16KACyeSRn/ChX8Nr4ma8hcZNNc
 SHO70wvdZnHs+ZUZk7oyOYHaNhuc6x3s4+kjKsgdiXX/Oc/RKQZyrRsZikycZ+1+53ToTR0mea/
 NnikLZfgsQMOX5U37m3OFgFzmEV4sUdjG+FbvkJB9HsbK+qVaXb+qTx4Pn4W37YOJ2d5RaF2A9W
 ZK70ilcrSiph3lk2oxyaxhd/CVxuUqwcNcuIjfl1IkJ9+INYR2LPAhO9qYfsCelb4WMv6uO49fe
 5vMrP/3DPLfBcRZlfC41/dgGEyVS+piZb7LKY6A8p43+8/69nApFW7zVmh0zRjfBahQ4gnoQwEs
 MqYOen2Aapre3wV16yg2FAN+DslDRjXk3Xmv3
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id
 98e67ed59e1d1-3b946181500mr1936903a91.34.1797418337814; 
 Wed, 16 Dec 2026 02:52:17 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net.
 [24.64.171.237]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:52:17 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Date: Wed, 16 Dec 2026 03:47:34 -0700
Message-ID: <20261216105146.1375614-3-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: 0.0 (/)
X-Headers-End: 1xdmyJ-000000003mj-3b1u
Subject: [f2fs-dev] [PATCH 2/5] ext4: report the project ID and PROJINHERIT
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
the project feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project feature every inode has the default project ID 0,
which cannot be changed, so STATX_PROJID is not returned in that case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 10cd85d4c7..2461a901d7 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7218,6 +7218,12 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    ext4_has_feature_project(inode->i_sb)) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = ei->i_projid;
+	}
+
 	/* Return the DIO alignment restrictions if requested. */
 	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
 		u32 dio_align = ext4_dio_alignment(inode);
@@ -7258,12 +7264,15 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & EXT4_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & EXT4_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_APPEND |
 				  STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 	return 0;
-- 
2.43.0



_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
