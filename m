Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93033606A31A
	for <linux-f2fs-devel@archiver.kernel.org>; Sat, 26 Dec 2026 12:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=fELEnzgp;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=UeZjG79Y;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O0ys4NtG;
	dkim=neutral header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHJxySsX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:References:In-Reply-To:Message-ID:Date:To:From:Sender:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=Hy+M6h5mX3kridQZisaQPibeOB4l4x79WbP7JUtk6FI=; b=fELEnzgpBT9amezAgL/ZFQuEr9
	fEAnpcybIh1Vls2Ors6/rNnv/pyHDI4WuuNHQNMnwUglJp3CVNi0lFY0/wFLEImb/eXMQlYLRg/r6
	gxN+poY25yHR3gVTutpGy5Ey+HLFO37wewltyJPoZzRmkCcx2I30zmYFiimS4PIFmQbU=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xhRIB-000000007Gt-0IoO;
	Sat, 26 Dec 2026 12:54:35 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <nzzhao.sigma@gmail.com>) id 1xhRI9-000000007Gl-3nZC
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:54:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Transfer-Encoding:MIME-Version:Content-Type
 :References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=; b=UeZjG79Y+UFl7tV21/fhmPHfuw
 Xa8VdsdwDUd3YzzBepBQHNADg7/+n1mhih7tM9lbTBI1gOiqMAmw14UnqcGQ7nUoUT7cVCu3qBdG/
 5QZyNq0q2yzzexQQuqae9Q0IuSFH9G2RvrCXr4gwuPJABmf79qHknOBKw7bLRXDjTGQE=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Transfer-Encoding:MIME-Version:Content-Type:References:
 In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=; b=O0ys4NtGZfKthoOS3M9hfdwu3C
 twAXrcdIsEnjF9IsdYeHAwb7u/P2aTYsP3lWmnItIJoddambYTQw7n2oQfBQNxuAP4kOyqtyoLEez
 X6ZyGh8T+WEWVWSQcEJ3aNEfLUWg6r9hourUcI8cb2M/9FdOoZMA3e8miQoo4rh9j7qA=;
Received: from mail-pj2-f2.google.com ([74.125.227.130])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhRI9-000000004XB-2UOW
 for linux-f2fs-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 12:54:33 +0000
Received: by mail-pj2-f2.google.com with SMTP id
 98e67ed59e1d1-3b532dd0fb2so853538a91.0
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 04:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798289668; x=1798894468; darn=lists.sourceforge.net;
 h=content-transfer-encoding:mime-version:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=;
 b=zHJxySsXcDYHZm5/F1X9h6cR/jIrzktXUqhvTAoVIzKvQmIxra+s2taH2ThnqX2zWy
 8jIEiEk000Sw2Lczo+OwOBYSScdDVjIYmJqSPYfuOJKK1PpIoPZWiJ45dmQknkjv4cv+
 Uw6bmJKVT7prg77hiuU+chwsLeGWCSCPURdGYXzwWXXyRBj5bohlmyM+GRktd0J5zTUH
 F7kkqaWCS+Oap78g9s+9iDVhJ4NCn1BQNorBTmRQk0YjJ65UQGlrd3Gz8MGkliPk9FtF
 lOjbRW6EwK4vFKM03kUc5MM7N6r7AOuuRQom9V3uOKxo/6xBtNa71pc8LxhbZYEzgaGv
 C0XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798289668; x=1798894468;
 h=content-transfer-encoding:mime-version:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7o4+Fq8r4XOgymMjoQRqpEe3re+dSCQMurActbfWhQw=;
 b=ZP9lTR16lKLKfIV1D1ZSWWsduNgbzNoWSfBiL0ol1Kryp0P1imtW+ouOWM99ER0dzY
 GpAoLSqk/LttuO3HGdKpS979oEll+Q48lBAm5wsK2uoGlMhK4Geli5/m9hq2FhCeAwJr
 j7aSqBMR2FH9xC9Oi5HV8zqaY7R0AJT2W3RtNeNB0U2n4xSNmGSdw15jJJzCSeSbhPFi
 PBQcg0XKLRrkOM8Aq0HP4ZBifUWkM7pMftflNtbnbevwNZLlRfY/U7c1qCcS9B4K7lVW
 XGKPYix41GCAtFYwsWgFJGRXhqZ1Pkn45ZZ+evGShFwRSOHqdBvWKG5HJnUKlB+y+raW
 KRsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG4rzb5DKiPv348w+zSVr0SS2nLtc5FalCWEXeCRyFe8nsbdsIGMORo9pA93mr5fv5/UEedFRbFdfUaGq9bAVCj@lists.sourceforge.net
X-Gm-Message-State: AB4q+uHVlOzDp5B24MaU5QHFmZj6r5dQphzi9fFVTVWcSJ+Kkiml/f5Q
 jeCwpWnQYjeORUURrIRzCeuxQnzMNxipbz5LHfhFe9dLKN4iV1G8uUTQJXTcyLX2
X-Gm-Gg: AZFdTZeVgdgJAtrmIOGpgwHArowxQC1y3Z2BDF9/GBy1sYpeHAtwIYBRzb8InqVC4tz
 Zjj74xtwJKfssQCeqqPdl2Tz7rZpyOWyX6X0oYBFXjK5888TTnzOTzC1SrpY4yfemqtMLJnqHb3
 Gxwiq48tjkpQrKnK2XgQnfCMpvZqNTCVAQ0c2VNiWOXiStC5f5X3R3rkR7KefFNaNEeASnnXMqh
 fgBFTxmTD1vtMLazIg52QmWpBaL6WzBBOt8wta2J6m+Uokng4CDJfS5Be8MNAvwEB4aVB4Rf774
 +Z8Cb8KMppqoWY8vSX3iJxmYELpqZAgq4xY0CGlt01060T02dYIL7XtXPzAb8c42CZGjI3RXgta
 bgp0qs787igEMAEVTGFz9fCBIGZNgdOKJRRg5XwuyHXhEb72AXMTiu09NWEyMZEKG6FVLQWt0Wi
 WkCO3aGvqrdAFCRk17tlsrUN2S+D5KaZj2r9a6hUYU6Tjig3JSzzHkC3bAxuI0o/RHy8R9ZO66j
 mKsILnjrF9VnwA1rm3BCuYHYJj8qB07G+i/qrr++Lo2Eeq4zUorc7cQo6M4Zb/raK5xEGDzbyNI
 0I7W6Vd1u3h7RCR9YWdP6f5jmYLiKUgsm0bXf0GYXXCS9Rh90L+6s+C4YBqfIqd1jFaIg2/yD/C
 U+vogOdLKsheT
X-Received: by 2002:a17:90a:e7d1:b0:3b4:fcba:8c57 with SMTP id
 98e67ed59e1d1-3bbbb4a15a1mr11959857a91.20.1798289667809; 
 Sat, 26 Dec 2026 04:54:27 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb815599a7sm30533713a91.5.2026.12.26.04.54.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 04:54:27 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: luojiahao.fs@bytedance.com
Date: Sat, 26 Dec 2026 20:54:23 +0800
Message-ID: <179828954959.3421046.9597153815119122000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
References: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
 <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhRI9-000000004XB-2UOW
Subject: Re: [f2fs-dev] [PATCH v2] f2fs: compress: fix FI_COMPRESS_RELEASED
 checks
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiahao,

My LLM says if a released compressed file is first disabled and then
re-compressed, FI_COMPRESS_RELEASED is not cleared, and subsequent
fallocate() calls will be rejected.

Currently, the only places that clear FI_COMPRESS_RELEASED are
f2fs_reserve_compress_blocks() and f2fs_truncate_blocks().

I think the root question is semantic: should FI_COMPRESS_RELEASED persist
across the inode's entire lifetime, or is it strictly scoped to a single
compression lifecycle? That is, disabling compression should discard any
prior release state, so that re-enabling compression later begins a
brand-new compression lifecycle, completely decoupled from the past. I'm not
entirely sure what the intended design here is.

Hi Chao, Jaegeuk, what do you think?

Thanks,
Nanzhe


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
