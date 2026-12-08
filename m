Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28925606A31D
	for <linux-f2fs-devel@archiver.kernel.org>; Tue,  8 Dec 2026 05:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Wi/5yZ/B;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=C5po4pEj;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=O2cMkA6x;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGpfoWvD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dj3xPHlcDhBPS62GK/QNaGjssYxMzgDFYVswIMB9MO4=; b=Wi/5yZ/Byh/VvcGK1Fcw/SPSag
	1TK7kfdqJBmcKko1UjcSe0vsqoJdlOSBxmJPVDyaV8idhmGgQ+yU1OURQ4PN8R7yCpjOt7K7joCYX
	/gmr0Uy68zlpc0oMHD19LZ+lfDh1WTFqpC8+e7E2dr7Y89+0y93Xa4LdGhRNy++LaInE=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xanfy-000000003Oj-3OXi;
	Tue, 08 Dec 2026 05:23:42 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <ebiggers@kernel.org>) id 1xanfx-000000003OX-3ISM
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 05:23:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zTg9Vn7WuOq6mPwI4pFKZxcGC+3MH1qdMEAcspeO604=; b=C5po4pEj2+XJRpuGePiOqsqgZN
 3WD0/EJxiGg7EvVDj5Is7MM35W0VdYL3b6ECX7OPKmIW6wFBTa4YM6dHxJJ6P/Ik93SrdPCToDORM
 YkZ00YVQ6LlKyzvViVcyZCuCdlhosjHPHg3pYrrXYXqbCG9vAhbf7nbGkVbYF3KQjd5E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zTg9Vn7WuOq6mPwI4pFKZxcGC+3MH1qdMEAcspeO604=; b=O2cMkA6xq/CKxZRa2kS9F5aJ11
 xcjyhpGXIL1O532W2seV1c1b4xvy71Tp9FHyD6tEKaUf7qk3aBDa5tPrVqxSGd2507RdHpsSh1G+l
 cFuFdHgYgRbOI1AFFGHxfb/RHeXKzB++41MJr4zRvjMhNL8BFiW24BV7oYUo2Siid1X8=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xanfx-000000006vH-0ls2
 for linux-f2fs-devel@lists.sourceforge.net;
 Tue, 08 Dec 2026 05:23:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8697A61289
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Tue,  8 Dec 2026 05:23:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2904C1F00936;
 Tue,  8 Dec 2026 05:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796707415;
 bh=zTg9Vn7WuOq6mPwI4pFKZxcGC+3MH1qdMEAcspeO604=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LGpfoWvDnF4aVJbs0vNvSC0NfgnMOclCqtwxQPK3E8Mo5dLeHJrYYgqSHurt3B+oG
 isPGEeLdnqbYgADMyiJ5Zq9htOaDH3oeMKvd5obTKfoQ7/SrdgWb8UxzPcaPAiwhjQ
 jODOsRQCgTbQBRbAxIyXWARnwmmQG4GKXqaXw/Zq6AInGLR9SFI2quDbR/h2C/y7EZ
 CTy/1FhdN4jbYQB5VGwELJI9DbXP7oMadgT+buhkNSF4onGXV28D327tXAmUIEbtXH
 2nP0QGx9eHTfqjmkzIKiOIs/l0D7Td46e9Vj+K57v80kfseGgCp9ty7VxR6TDBBTbH
 J2E86o8iO+vEw==
Date: Mon, 7 Dec 2026 21:23:33 -0800
To: linux-fscrypt@vger.kernel.org
Message-ID: <20261208052333.GB33613@sol>
References: <20261207014039.68041-1-ebiggers@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207014039.68041-1-ebiggers@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xanfx-000000006vH-0ls2
Subject: Re: [f2fs-dev] [PATCH] fscrypt: Don't allow test_dummy_encryption
 to create v1 casefolded dirs
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Eric Biggers via Linux-f2fs-devel
 <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-21.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 05:40:39PM -0800, Eric Biggers wrote:
> Directories that are encrypted with a v1 encryption policy cannot be
> casefolded.
> 
> Normally, that's already enforced:
> 
> - FS_IOC_SET_ENCRYPTION_POLICY fails if it's used to try to set a v1
>   encryption policy on a casefolded directory.
> 
> - FS_IOC_SETFLAGS fails if it's used to try to enable casefolding on a
>   directory encrypted with a v1 encryption policy.
> 
> However, the "test_dummy_encryption=v1" mount option bypasses the above
> checks.  With test_dummy_encryption, all new files, directories, and
> symlinks on the filesystem get automatically encrypted using the test
> dummy policy.  If a subdirectory is created in a pre-existing
> unencrypted casefolded directory, the resulting subdirectory inherits
> both the casefolded flag and the test dummy v1 policy.
> 
> That makes the 'WARN_ON_ONCE(!ci->ci_dirhash_key_initialized);' in
> fscrypt_fname_siphash() reachable.  (SipHash is also done with an
> all-zeroes key instead of a key derived from the test dummy key.)
> 
> Of course, this only matters if the test_dummy_encryption mount option
> is used.  That option is only for testing and isn't used in production.
> 
> Nevertheless, fix it by rejecting this combination in
> fscrypt_prepare_new_inode().
> 
> Fixes: aa408f835d02 ("fscrypt: derive dirhash key for casefolded directories")
> Signed-off-by: Eric Biggers <ebiggers@kernel.org>
>
> ---
>  fs/crypto/keysetup.c | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)

Applied to https://git.kernel.org/pub/scm/fs/fscrypt/linux.git/log/?h=for-next

Reviews/acks appreciated!

- Eric


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
