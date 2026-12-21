Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20360606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=lr183iXG;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=mTcco4jx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=FtdqHLmL;
	dkim=neutral header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=P4IPi/2S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Content-Transfer-Encoding:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:References:To:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WxuqLHoE1c1R+YKwpReVto4E96h9X6L0uO7RDIJsfKo=; b=lr183iXGDO8bJs
	Gp4rRkWFE5LbGfHGV20Opl22oFTcGLR3cpfWyyVCOtw8KR0wEqfqORA5brDsWLnckFvpj1O29PNXF
	poo8I7d+81wz2NKoz0kbvYCezxIi1pGkD6XYayptA6rWQ0ncfGHl3WA6h/ge+II/xBixvfnUEQwOb
	QDI=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xfdDR-000000004wU-2yel;
	Mon, 21 Dec 2026 13:14:13 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <xiubo.li@clyso.com>) id 1xfdDJ-000000004wJ-0yjr
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:14:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:
 From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=; b=mTcco4jxh4WiJqEY4HSVsYAB4V
 w25uZs1c8IPy6bkOLvvcfX6eIeYg27c9KYNusQGQ/o+S7ngWpCB4y8sbQU//yCb1nsRTtiyHr1PK2
 vQg+M7LzuFqYQpoHR3GIWDnJwBh8HgcXXKOJo1dsSw8btFJ2c8wLVoWUZk3RH+XSXY3w=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
 Subject:MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=; b=FtdqHLmLJKAbxPxGFAtOIZLzSr
 5mfQjcnlHwchnwS3VzEKhovCGEiM6kd/slsLLEEwu7MVPkTcIwuWZjamkO4ByYlOBl6h7u8oH95ZN
 3NkMLQQTwXKJ2YQjEuTyOObdksu4e9Il/oKjx0Dq1kENCZoRzFq0lKdZpeY31EQ6ybh8=;
Received: from mail-ej1-f54.google.com ([209.85.218.54])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xfdDH-000000002H5-1fFf
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 21 Dec 2026 13:14:05 +0000
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c521de65d01so687917766b.1
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon, 21 Dec 2026 05:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=clyso.com; s=google; t=1797858837; x=1798463637; darn=lists.sourceforge.net; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
 b=P4IPi/2S7amq2YRdUv2/O8u4IP5dQJ0YnHlgbOp5PBLJsYAD3wKLwW+vUJ1EUA+mGi
 SGtHmpvzO1Go+Ur3lnb/oJ/K4OAqjUkDrC5xOymDWbXLVZL4Y5Xaai3Tp9iFDvgrhMqS
 y00tMWB9tWn+nzJJd0hNAABVNyJ/HzHwf98HE8c16fSQYV98KbsUxA41u5ahWclXI3Rc
 3AiTxhbJGBsa3l+lA5DzwXHaqLg47pW0jfEjB6X4aL73YuM60lH9pxBVJVd4ekv55eXY
 GW1yCUUtv81KNeEcSVgyDshZJDQpCN+KVafLMgwPjcChKVQNvODYS/SUxhUvymf4xz3n
 pMlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797858837; x=1798463637;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zSGNULJ2/NRJTpTVYtuXPQCezB9MDLEYs/byvdCu9JY=;
 b=RFW/TTmfMTXUqhOC75T2AA9mfRGT0BZlNi2tr0Woe02cRYmbSgU0+PO4We+P4Qgs5v
 asDj8hipA6BxNPsHRRZi26exP9DJ24OiUmOl97L8c2hf52TGjyrbyo6NVDidXBc7kdrb
 RMNj6KqDoGBEXc/XDxBYJ87JWJ7+uyEVo9J7vIuHYWiQkOl6lTcTGdqMoSsn1l/CpIjw
 5RCead0dTcfG5RlnFZqy/kw2z7U+Xhogc53TXI1h/lHCwdCVGAzqCICe7ubRGgTGuNfm
 8d2rbJ2pmMhLr9rhZi+3av2befKywD9JDoeoZ2+ycqurdOOeQJ0wl3rvJr6eEDzm73NR
 lF5A==
X-Forwarded-Encrypted: i=1;
 AL+hErFmGOXq5xCAWwcUyIKlQikIr7glI+wHFaOLKzlWXNq8/D/OAIahVfG4tDXW7+iwVZV/dVaZaJUDeWDthA3fTeJV@lists.sourceforge.net
X-Gm-Message-State: AB4q+uE46ts/xl2XF1fOO1n2yNkQaUUm3rtR73TIwMiAr1Dy7XIlJ7Cl
 R4cgprtxLpEjJF2M0sg7pSwyrKdIIC0xlC9vCQfPNKW3WSoinAYABzvCR+KEfb5Gbl7FnjgVObs
 9c9oeTE4=
X-Gm-Gg: AZFdTZeyBEJVQkaebB60IXFgNRTW2qM+RqJPK1ycRiw2SMKyyiG8pzJCeppdZ0leTAU
 DUWVgrPfVEmD5OJgD/EMrC86ykz+AErFO+im90NQcCTT1LdtZejg+Qffgyy/KSf1WUdtVwtB5GO
 Cy80OhiLONazTtnjf1BnsbKIarZbHDA4erwM8tVULghgbSG8GNFH9I3ENtQusUuNPY3I1f39lHq
 x0gzNFddkfinlQP80CUmiqsHHTtqog1eJRONIXzbJ5BYi3WZm7UjiYEDWbPk+HwavmRaUmMd3KX
 3KMZTp7eJ3DMq5/adPYjJiwR7h1FoAziRFCol0wGhMSifJ427LR6kSIGE5XDfxdJohhY1FCcY5L
 9fK38rLUVYRVuPdBLJLZHNZqdfhUVkMN+MUU4envvg+48/yE4OQbHJj/0PQPQMpR9cPGrA1909G
 8Jt8WA0r98nGBeFlAjMATrGppwMXrHnjlGpCBoI1dYDvBu//nTOMEPKajUBfM+cL+h/Go1jvsgP
 xTBQWTwWwSefTxCgg92NHgU+c57mllc96WyPeKdSjU/qX9kgPyhW+CKDNAPx5sjyVxWwqurDeqX
 mnLiadUf6ZEVOWa5zK/G10fWmhg6tD8oGCJgmhQp4KTDt9DEUdOKliC8lFrHK2v4nBrvwRk1HdK
 gzPMwgM+GfoMqUNXIT0BaKZ1xeIoHCJJ6hTW6qh2ly/VjfiRLj6Kg3O1FLgABgSk0UOmIaYv38o
 sCN74cRiY=
X-Received: by 2002:a05:600c:c088:b0:4bd:b54d:318e with SMTP id
 5b1f17b1804b1-4bdb54d367amr88297365e9.21.1797858520054; 
 Mon, 21 Dec 2026 05:08:40 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce?
 ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a4ff7f6sm46191985ad.32.2026.12.21.05.08.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 05:08:37 -0800 (PST)
Message-ID: <57c614be-21e0-4f39-abb3-1aa9942734c4@clyso.com>
Date: Mon, 21 Dec 2026 14:08:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Chao Yu <chao@kernel.org>, linux-fscrypt@vger.kernel.org,
 Eric Biggers <ebiggers@kernel.org>
References: <20261218120533.2866891-3-chao@kernel.org>
 <20261218120533.2866891-4-chao@kernel.org>
 <b08c8359-0a79-4dae-ace4-34b1de4a9556@clyso.com>
 <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
Content-Language: en-US
In-Reply-To: <953b151e-4168-4392-acf6-22c69fbe0063@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xfdDH-000000002H5-1fFf
Subject: Re: [f2fs-dev] [PATCH 2/2] fscrypt: don't report errors as policy
 violation in permitted context check
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Xiubo Li via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Xiubo Li <xiubo.li@clyso.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net, linux-mtd@lists.infradead.org,
 Jaegeuk Kim <jaegeuk@kernel.org>, ceph-devel@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 08:15:07PM +0800, Chao Yu wrote:
 > Seems even w/o patch 2/2, previously, open() may return ENOBUFS when 
dentry
 > cache exists, then after patch 2/2, it becomes more consistent for 
all error
 > paths now.

Yes.  -ENOBUFS has been there since 2d332d5bc424 ("ceph: fscrypt_auth
handling for ceph"), it is not something this series adds.  2/2 only
lets it reach the first open(), link() and rename() too.

One small note: the cached open() gives -ENOBUFS for regular files
only.  ceph_open() calls fscrypt_file_open() only for S_ISREG, so a
cached open() of a directory with a broken context still succeeds.
That is the separate ceph issue from the end of my last mail.

 > For the log, we can return -EPERM from ceph_crypt_get_context() to 
keep caller
 > to print "Inconsistent encryption context" message, or maybe we can 
print more
 > details in below error path inside ceph_crypt_get_context()? Do you 
have any
 > suggestion on this? :)

I would do neither, and leave ceph_crypt_get_context() alone in this
series.

-EPERM from ->get_context() does not look right to me:

- ->get_context() is not only called for the permitted context check.
   Every fscrypt_get_encryption_info() caller gets its return value, so
   open() and truncate (through fscrypt_require_key()), readdir() and
   so on would fail with -EPERM, with no "Inconsistent encryption
   context" message there.

- After 2/2, -EPERM from fscrypt_check_permitted_context() means "the
   two policies differ".  If a filesystem returns -EPERM for a context
   it cannot read, the two cases are mixed again, only one level down,
   and link/rename map it back to -EXDEV.

The ceph case is the same question as the ext4 one in 2): the inode is
marked encrypted, but there is no context that can be read.  ext4
reports it as -ENODATA, ceph as -ENOBUFS.  The MDS stores fscrypt_auth
as an opaque blob and does not check it, so for ceph this is the
"somebody else wrote a bad context" case as well.  I think both should
get the same answer.  If Eric wants them to stay a policy violation,
the place for that is fscrypt_check_permitted_context(), which can map
the ->get_context() error for every filesystem, not ceph's
->get_context().  If the error is returned as is, as Eric suggested to
you before, that is fine for ceph too.

For the log, I don't think ceph needs more. 
fscrypt_get_encryption_info() already prints

   fscrypt (ceph, inode ...): Error -105 getting encryption context

which has the inode and the reason, and it is rate limited.  Losing the
"Inconsistent encryption context" line for this case is OK, since that
message is now for a real policy mismatch only.

-ENOBUFS itself is an odd errno to return to userspace, I agree, but
that is for ceph to sort out and not for a fix that goes to fs/crypto.
If we change it, I will send it as a separate ceph patch.


 > Either way, I'll update the commit message table to not imply only
 > transient errors will be propagated.

Thanks.  Maybe name the two cases there, a missing context (-ENODATA,
seen on ext4) and a context that ceph cannot parse (-ENOBUFS), so the
errno change is easy to find later.

Thanks,
- Xiubo


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
