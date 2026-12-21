Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDF0606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 04:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=IuA8wXUu;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=AUEjns2u;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=febincq7;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f41JBwFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:Message-Id:Date:References:In-Reply-To:To:From:MIME-Version:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=GKnu8GaUnejeTQ2JLvOMRngcrNGfX+Zmcx7bHuu6h/c=; b=IuA8wXUuJ8/cA/zm1pSaSOyEAk
	N4YQemfIBUQwv3ZdK2FJoKDVHJ3fiuyCNm2cTmcdxQPTeBzMihX6mQoaWgFVFwTsqfBwYMtcReoqx
	rTpB/EJFcQhm2CX29z4WOFu/uUqaY/+eAEDw2rSEEZW/+zyDetf+jmIxhSSMQwVv0o34=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfVBz-000000001mB-3DH0;
	Mon, 21 Dec 2026 04:40:11 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <jeuk20.kim@gmail.com>) id 1xfVBx-000000001lu-3FGO
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 04:40:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Message-Id:Date:References:In-Reply-To:Cc:To:From:
 Subject:Content-Transfer-Encoding:Content-Type:MIME-Version:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jRYvoiOHy66bqdhRa5M+uburPZ+rb1KjvPgf4KXVC1w=; b=AUEjns2uctGNxdUlpW402lYXnD
 1KVQqe8IOQmso+b+DWda1rI6fUw7JqkFNbfvutfW5XYQrNzKTB6zARGUNrnxPH92v0QEBEZuRmcx0
 0cO0oHzLuDn2KsIDfAT1tscUNfBSFuwwqDF01W5GZ4eraN6uWVWWO3cDKnZOiAdkGUsk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ; h=Message-Id:Date:References:In-Reply-To:Cc:To:From:Subject:
 Content-Transfer-Encoding:Content-Type:MIME-Version:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=jRYvoiOHy66bqdhRa5M+uburPZ+rb1KjvPgf4KXVC1w=; b=febincq7LxEHHh59E7nFNGgbzl
 e8ShY2g7zEmwcPtKjzWF6BfI8BhaRROcquxugt7t65uoPLQq22UehN4FrMRymEA9cn1WWMDzuVNrD
 dFHK4oczvvUIluJMZjISQWnBkjmq4l6u7zolJ57atQoISpjdJStLZdNqe7iizJBNlSQE=;
Received: from mail-dy1-f177.google.com ([74.125.82.177])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfVBx-000000004IJ-0xwd
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 04:40:09 +0000
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-387486ad5abso6838063eec.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sun, 20 Dec 2026 20:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797828003; x=1798432803; darn=lists.sourceforge.net;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jRYvoiOHy66bqdhRa5M+uburPZ+rb1KjvPgf4KXVC1w=;
 b=f41JBwFlAAkDys1XPtEBgDmB82VOaW0i/XvO4pAsfOumZoiIxUWYrcIjUU2m33y7Wl
 6iKSP4QilieVfaja+DoVL093u2fCQcIYKADCbbs0Fq4WThXPy5inZjiYvKgwKQzpWzBA
 t2JWB74hNh4vlEDl8iSQpaC0Bk5AoFeLI5EWr4C3VKVRtQu7On0YGkfHVF/6HdtFpYeO
 ebhO2h54tudfQ6f8f+AX3dWJZDfrExmKznTDQzXJwCnNakY4PG54I6vOtm/ILpmivcFn
 Ef0ulaXLJZVLTn7bidNBtqCRF+nD09FDmAoWzqM10fgJAgbTdZZrLspWMlv3uYgP5Mcs
 kyig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797828003; x=1798432803;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jRYvoiOHy66bqdhRa5M+uburPZ+rb1KjvPgf4KXVC1w=;
 b=RJn99XxiIIgQE/kkl0z6g7flJsWNVi5Fk3nvmCdCUpP/wB4bNMrqEkCQqc8ZSm8NZx
 b+lu7kYNhg/yjPuwjIZyz8K/1dm16/2m6uKsmG1NUVLbVtJ8VfVECwoZiiHR+F0Wl/Jv
 b0HHb2PiEV2kUJAvZ5r9Hev2ld6ADWnCWAcQRCvmoQD28STdnggxSgNfiJxhkLFwENkH
 jRtXwohHBDiLXewikJ620XW07fENFCd+KD5QDGJeDY/kJYSq5Uzv4qH0ctDMBbf57JCr
 DQ/3NLhsscRYCz/kZrx877+isNbaxsVBOQoQdAeAzYd/VijKTXo9Of7z2xx8z94iURND
 EcOg==
X-Forwarded-Encrypted: i=1;
 AL+hErFwpZLJPncPUcUGJRTnHO5/F2drOqW0I5uimZadayFp+ZoyYQaA6ae2ASyFk03yJulICH8Rl++kGhWY1W4sv48n@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGqEv3JRtT6MAPcnx0lRHGN7qfCcX8EKAqmgouEFMK4pNcKErOb
 jnXnyeVO+g4aMQZUGZSZgWA3UlYpnhbrhs+UvnwlylE6N2LrKR1ox3wT
X-Gm-Gg: AZFdTZdF1wIvR5kwAjfZqguQ4OC6OBACkydgkbczyBtc0wsiJQvCqbp9VUMcoOqscd3
 UBt39vbgECupCjR/b4/s1+YWkZCso2sLAWtnsjE76He9EYL8J6KM/txV1QtoHLDdaobnlfyBV7e
 Sd+HK6zzEL7r+zRzm9U4rPHwPPzpDA5aJ80ONVm8vobh3rJxWb0+FU4Y9xigEM/U1s9FCTEfGOx
 uCsrqiIrGurvhP/ie4/0pKSG5l1lSkSxaz1TARKzDfe9T1akFSx+twV/xfrq8fAt0NU648bGCcU
 b1oOejFEM1WbDA9s2uHY1Y0zzaxAn9fR6g1ag6tm6zKKRsu0Pp4DdCFTauJooLteLreqewuibB9
 B17O1hCPz1Z7iXfe5bcbFVkxDkXctC91vYqAOYph0RzfHEAaMdpDX7Mj2qq3+TWSJtk9kpBtxiP
 Eweawg8JrZ3qv35K2VsBfbTV0GIjV6nK5Irr/Tvlym1jucZF4EtjQ4zk9e4LMiPX2G5kQJyt8yk
 F6VoTw/mx1Fd769weTG6+1kw/RGFD/3lXpEeAW5VvnH3HYlegSJ85TSVLzcJcZimkCBUy+6xwAo
 LwS5ePki5hlELiUUqFmTvWwWSSTBTdKtZqS4cGWS3l4jJcTkRYVPQNzkcD2bsNS2agxoAE6yRLR
 0LwGF+TU=
X-Received: by 2002:a05:7300:b213:b0:387:4726:abb3 with SMTP id
 5a478bee46e88-38a9a55b210mr7788507eec.29.1797828003514; 
 Sun, 20 Dec 2026 20:40:03 -0800 (PST)
Received: from [127.0.1.1] ([211.226.54.223]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a300527sm22309003eec.6.2026.12.20.20.40.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 20:40:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jeuk Kim <jeuk20.kim@gmail.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
In-Reply-To: <20260828072017.44569-4-jeuk20.kim@samsung.com>
References: <20260828072017.44569-1-jeuk20.kim@samsung.com>
 <20260828072017.44569-4-jeuk20.kim@samsung.com>
Date: Mon, 21 Dec 2026 13:39:58 +0900
Message-Id: <179782799842.1077066.616868236840829595.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xfVBx-000000004IJ-0xwd
Subject: Re: [f2fs-dev] [PATCH 3/3] f2fs: add ioctl to force
 out-place-update per file
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: linux-kernel@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 Yohan Joung <jyh429@gmail.com>, Jeuk Kim <jeuk20.kim@samsung.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 1 lines skipped ... ]

Hi Chao,

Thanks for reviewing patch 1/3.

A gentle ping on patches 2/3 and 3/3.
I'd appreciate any feedback when you have a chance.

Thanks,
Jeuk

-- 
Jeuk Kim <jeuk20.kim@samsung.com>


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
