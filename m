Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA15606A321
	for <linux-f2fs-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=mfRgVvzH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=Wrl3FeSR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=lez6E9Sw;
	dkim=neutral header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exdIg7Fb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Transfer-Encoding:Content-Type:Cc:
	Reply-To:From:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:Subject:In-Reply-To:MIME-Version:References:
	Message-ID:To:Date:Sender:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=enmX6HbSTJrLiUwSfrOAdtnzn215TOKVl32MYd+4mrY=; b=mfRgVvzHELWESumCbI9Wianu7I
	rxQDnpgsljqnoEKWaygUk3h89klPkrIlAexjYfQ6vuN66jNhOYy6wDtR9mhGTQLKIlhm9sMEvoxpk
	bUaOIrJwUE0NjvAnctYdIQhSy3fpowwbtBdSmhhTYjLTEq6u0R8gHxtelv7OFUFzXvJY=;
Received: from [127.0.0.1] (helo=sfs-ml-4.v29.lw.sourceforge.com)
	by sfs-ml-4.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <linux-f2fs-devel-bounces@lists.sourceforge.net>)
	id 1xaaNp-000000001r5-3CI5;
	Mon, 07 Dec 2026 15:12:05 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-4.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <zlang@kernel.org>) id 1xaaNN-000000001qY-3sAC
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 15:11:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=In-Reply-To:Content-Type:MIME-Version:References:
 Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V2MOAwkQbjWXKzsiiqSD6DeQRaZU0D6Ufyx8JmXXoY4=; b=Wrl3FeSRDZtJxp66pPByCIfZQS
 9E331mOBAQN7FGeWIqWSJw59CKtT5IlGfhFvosECqAMFVtE3/9KItn/kyKGYUJxd5ZIiaKxganHGq
 E3q6E8WNFPb81gVM/Iyrd3UNjF4mLivfJIbhOrsM4OuJTVPmn0Ykj+jnP//Ba0pRPqvk=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=In-Reply-To:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To
 :From:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=V2MOAwkQbjWXKzsiiqSD6DeQRaZU0D6Ufyx8JmXXoY4=; b=lez6E9Swkn5N6MEQsY7KSkOwir
 567czRyL8S9mKRYib9Hs6wyoW3tqGnlWgOvhOXZ3KT86ocVm79hFmw6SGmlh8MnCH8HcXHS5DwvVR
 Yvteyj/XuszWB1Wl4Jvvftxhw2UnrD1/xz2q/n7SKOpVq0+P9yLklrvu3er9NLRzVLlo=;
Received: from tor.source.kernel.org ([172.105.4.254])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES256-GCM-SHA384:256) (Exim 4.100.1)
 id 1xaaNM-000000003VE-1DoH
 for linux-f2fs-devel@lists.sourceforge.net;
 Mon, 07 Dec 2026 15:11:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 92D3F61547
 for <linux-f2fs-devel@lists.sourceforge.net>;
 Mon,  7 Dec 2026 15:11:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BBA1F00A11;
 Mon,  7 Dec 2026 15:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796656290;
 bh=V2MOAwkQbjWXKzsiiqSD6DeQRaZU0D6Ufyx8JmXXoY4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=exdIg7FbbXeVtZ99rw0CqGb8K9EGOoCdYK5EEv1z5mfEbTx01PRvkjd3tlF2RGrCH
 XKHZlBK2GxXOXjl1XtAeJmpYERvFedD996iPJsFOb3yfJNxYSkqYZRulZdj1zz7kCx
 KRM3PdlmjCTV/kxPGRjnFQ+oY4EoSqqX3T4qweYjHNri8IgUpEElii/0hZ2keUHpYu
 Oyia0IdqgKp3QqseNRF2BujIvJtOn94Kn0Qc6RDun74Ne0v+Y4F5EQJzF5JFTKKkqy
 sjnNnSlcGmnZgrQolOMRBUNPy9VOcRSfs6Jz20Ct3cmChz+xntv3bPvItjM19HrqCB
 ZMbUHbnmlfjow==
Date: Mon, 7 Dec 2026 23:11:16 +0800
To: Anand Jain <asj@kernel.org>
Message-ID: <axbFsfAAcCQ2Dvk-@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, 
 linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-2-c11fd1a5eaeb@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130-f_fsid-v2-2-c11fd1a5eaeb@kernel.org>
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xaaNM-000000003VE-1DoH
Subject: Re: [f2fs-dev] [PATCH v2 02/20] fstests: introduce
 _create_cloned_loop_devs() helper
X-BeenThere: linux-f2fs-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <linux-f2fs-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=linux-f2fs-devel>
List-Post: <mailto:linux-f2fs-devel@lists.sourceforge.net>
List-Help: <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel>, 
 <mailto:linux-f2fs-devel-request@lists.sourceforge.net?subject=subscribe>
From: Zorro Lang via Linux-f2fs-devel <linux-f2fs-devel@lists.sourceforge.net>
Reply-To: Zorro Lang <zlang@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-btrfs@vger.kernel.org, fstests@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 07:03:04PM +0800, Anand Jain wrote:
> Introduce _create_cloned_loop_devs() and _destroy_cloned_loop_devs to mkfs an
> image file and clone it to another image file, and attach a loop device to
> them. And its destroy part.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

This version is good to me,

Reviewed-by: Zorro Lang <zlang@kernel.org>

>  common/rc | 66 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 66 insertions(+)
> 
> diff --git a/common/rc b/common/rc
> index e6d2acf84dc6..02d9a3562c3d 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -1534,6 +1534,72 @@ _scratch_resvblks()
>  	esac
>  }
>  
> +# Create a small loop image, run an optional tuning function ($2) on it,
> +# clone it, and attach both to loop devices, returned in ($1).
> +# Args:
> +#   $1: Nameref to return the array of allocated loop devices [base, clone].
> +#   $2: Optional callback function to tune the base filesystem before cloning.
> +_create_cloned_loop_devs()
> +{
> +	local -n _ret=$1
> +	local pre_clone_tune_func="$2"
> +	local img_file="$TEST_DIR/${seq}/orig.img"
> +	local img_file_clone="$TEST_DIR/${seq}/clone.img"
> +	local size=$(_small_fs_size_mb 128) # Smallest possible
> +	local temp_dev
> +	local loop_devs=()
> +
> +	# All current callers mount the original and the clone simultaneously.
> +	_require_clone_mount
> +
> +	# Since we copy the block device image, we keep its size small.
> +	_require_fs_space $TEST_DIR $((size * 1024 * 2))
> +
> +	_create_file_sized $((size * 1024 * 1024)) $img_file ||
> +				_fail "Failed: Create $img_file $size"
> +
> +	temp_dev="$(_create_loop_device_like_bdev $img_file ${TEST_DEV})"
> +	_mkfs_dev "${temp_dev}"
> +
> +	# Only execute if the function argument is not empty
> +	if [ -n "$pre_clone_tune_func" ]; then
> +		$pre_clone_tune_func "${temp_dev}"
> +	fi
> +
> +	# We are about to copy the loop device's backing file
> +	# Flush loop device's buffer cache
> +	blockdev --flushbufs "${temp_dev}"
> +	# Sync system's dirty pages including backing file's
> +	sync
> +	_destroy_loop_device "${temp_dev}"
> +
> +	cp $img_file $img_file_clone || _fail "Failed to copy cloned image"
> +
> +	loop_devs=("$(_create_loop_device_like_bdev $img_file ${TEST_DEV})")
> +	loop_devs+=("$(_create_loop_device_like_bdev $img_file_clone ${TEST_DEV})")
> +
> +	# Help debug
> +	losetup --list "${loop_devs[0]}" >> $seqres.full
> +	losetup --list "${loop_devs[1]}" >> $seqres.full
> +
> +	_ret=("${loop_devs[@]}")
> +}
> +
> +# Teardown loop devices and delete their underlying backing image files.
> +# Accepts a list of loop device paths (e.g., /dev/loop0 /dev/loop1).
> +_destroy_cloned_loop_devs()
> +{
> +	for d in "$@"; do
> +		# Retrieve the path of the backing file
> +		local f=$(losetup --noheadings --output BACK-FILE $d)
> +
> +		# Detach the loop device from the backing file
> +		_destroy_loop_device "$d"
> +
> +		# Clean up the backing disk image file
> +		[ -n "$f" ] && rm -f "$f"
> +	done
> +}
>  
>  # Repair scratch filesystem.  Returns 0 if the FS is good to go (either no
>  # errors found or errors were fixed) and nonzero otherwise; also spits out
> 
> -- 
> 2.43.0


_______________________________________________
Linux-f2fs-devel mailing list
Linux-f2fs-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux-f2fs-devel
