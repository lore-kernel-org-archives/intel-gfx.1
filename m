Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2034606A32D
	for <intel-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 12:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iyB9xwlc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3066B10F318;
	Mon,  7 Dec 2026 12:34:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DD2C10F31B
 for <intel-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 12:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796646836; x=1828182836;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=GEMTnzz5xxj0BCS3+J2th41PWalLtWZ4PB5QKNiNw9o=;
 b=iyB9xwlcLkr1ZoNB//dDVQYzsskdIcS+1Qz4ADxQggw2Sm4hvdfPIGB5
 x5GrSJGGaX6PZITNhNqTbK8ltvbhTB35yzOLNyEMr9XQ0lqmnYmKa/kjr
 /jvkauQ2NsucUQ7vZYxX70PKf/eKvLmJyTISa70LM+v6I/3iDmgyI9N0T
 wPeczE9hg/Gk4KwN6/beAIGLydl4OAlPSA+/qFK8Flhu/WwmPCK8Khrus
 MPTOG5LDPAvd+vh6kAUrRM0xNmwd4DtNZaat4nvwSKiH1mPJPAqDmcB1d
 dNI7XgcoAf1R+RbSMfIXq9hIPnMpYKiJ3rWxug/X2hKpIiTEPNMn6/Kpo w==;
X-CSE-ConnectionGUID: GQZ8llx2RM6lgrDYK+cTgA==
X-CSE-MsgGUID: X5+4dZuwTrOBcHjgKdcmew==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5444959"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5444959"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:56 -0800
X-CSE-ConnectionGUID: b4/AAt6sS8qK7L1tfD76gA==
X-CSE-MsgGUID: j5Cz+6VjQkm/6/U/72+uyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14606307"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 04:33:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:55 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 04:33:55 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.47) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 04:33:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iy84PUKVtXshSyE/sMoYH3JlENy8kx0nrYfu+KnNaZ/nS+Wv6VcXQ25BP5RoQJFpPlzYemTYF/LQv7pwdZq38pTg8aQSDbgDmY3wq4wS3TLggBE0b5VurE6elxvF39AqRAXEj+YDenDX5DnL+aSP8AHwp03BFR1bKNTsie0W5551JjwUcPgB4IGOApASZxCAR2PGUK9YQxJ+BEblFQNzSX8MSyOmSEv0gjftC3xDNoIDFbx9igQG6JXJlKTDqjTEwy0qDXcmoZdvnKec943bvk0uC6433CYB0KcSSnQym4YtotHUvzViLI2U/ZBBiRCaEwutgKltXDfxxyAAjtTxqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GEMTnzz5xxj0BCS3+J2th41PWalLtWZ4PB5QKNiNw9o=;
 b=o+VdNBGs6YAgIrhdkhgOq3RJlVVjJvkmyDMvUcopDiHLHRayiYlwo9Y/EFD4XJxQVAZ4cDkA6vlfcaCrX9iYLAbMcBL/+xJz/z0R7/1m1T3WYtPzf3z/ECGqioGWLZfT0mYtHRZ7iUETRa3yVck0D/T2kDSYRnWUxtB0i0ZiEq4CDDqHJj113IqKmVEpAVaKJSG3XgfdqHrDA2D9vd2NPd4eVfsPM0zH7SK5fu5I58Grq7GdhKIOGi7D9DleKeryPeyL0ivSGWZNp6re/Z/pDC2mAEk4isEDHtdE7hFFV4LxOidDHIVkCjKIm2BiNG+65oB3ikcN3Z2MnmtPw9+g+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by PH7PR11MB6427.namprd11.prod.outlook.com (2603:10b6:510:1f5::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 12:33:48 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:33:48 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <intel-gfx@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <andi.shyti@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>,
 <janusz.krzysztofik@linux.intel.com>
Subject: [RFC PATCH v2 25/25] drm/i915: Remove now-unused i915_wait_util.h
Date: Mon,  7 Dec 2026 13:32:53 +0100
Message-ID: <24de26a390b7cfb8ce198722dc3fcd38786f4509.1796632862.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796632862.git.sebastian.brzezinka@intel.com>
References: <cover.1796632862.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1P189CA0002.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:802:2a::15) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|PH7PR11MB6427:EE_
X-MS-Office365-Filtering-Correlation-Id: d4174359-86fe-40f6-4a9b-08df545e57cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022113327099003|261022075727099003|261022115727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: ayH2S88SdnQk4o9qUeJ4vnJDsjdOTBwz6C43MEYdPURghV6WKrBkpeSi0UCldZS7kHf1lvuMOcvsinJY0Nsi+ZEU08gm31sqzjDftu4OjSMNfqu4tBGRFA1Se9l1u6RGBz1FK1D+gE3amovyhLgtkEaSqZEPhNFWJ4NuNziB7WxDoZou6mDAoBAut5ibuZ1KS+OySAhTsWx3nNYTyxfZ66Mp3otx4PDnbXlh8YVa8tWPrkwLTz3UIQGgm9/nIls8XCPZ2EJ+qO8GadJwiMMGaKvHlwG0Wy8NuSdAmvqjoeFyda5a9W3kmgpVgXqCmAydUs8U7wgY21FxhYh67hTGQvYtEkp56eC3TNsoeqXhiCtzN9FRBySPWIagcySQze4xaBSM0OaalmftgUFrWVktoe549hr6q9kY6To+4SqY8e9NyILqzlo+sOOfrpdhZ7bg+lWnr01Z+dsqgqsNWbF+m2VXaq4PYgJ59ij9e6Guq3x5HEN4PZVwqWmKIma843RGGGPnvNUdUeB8PtMZP92PFIcKaFxQHE/YqepMgKSSGjZ0apNKsq5WpQDIa9ZrCWnNreu4SgK1K+B3PdbTAaKpLkaVOmB0+idFRNuI5u+4bAH0/4ZI2nq5jW4yF07QfcqimSQJxoWYk6pwwRaQ7so9d1FFpTLm0PWKgiS5dBylLgk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022113327099003)(261022075727099003)(261022115727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S1hIRVRVWnJpV09LbTN2ZzZ3Zm8ycUsyY2hONmY0T0xNMWhTdEI5Y1RZazJn?=
 =?utf-8?B?MklaYVJHZ1d0eEFYMkNTVEhOelRwYUIzRlB2eSs1T3N3aEFqTFBrSFQ5emhv?=
 =?utf-8?B?R2tTUjg4V0JVN2VwZjcvT2xBNmY1TXNzNjZrSjhaTUxNTFVoN2hYS0NxWVZ0?=
 =?utf-8?B?bE0zYTZZTDVldmdmdk9KbmwrT3lVYUFxSFFEQUJiRFgzSkwzem9lRkJSNFVB?=
 =?utf-8?B?dWpYc1FIQ1FCYlRoOGs2ZjdMUjVXQnJRS2VIeXRka1NneWl1dk84a1V2a09E?=
 =?utf-8?B?cUNzcDRGazRpc2NqdTJKa3oyRHpWMkREZjMrc0luWCtKSkVEbDZQRzBGLzdS?=
 =?utf-8?B?bzMzZEFEMS85MnNVNWJrUkJLT2I1UWZ5a3BJZDhpRERJSXpKME5yN1kra091?=
 =?utf-8?B?NmxQbEtoWjRPM2xNbE1aUGZvQk1BaGhzU0kzTDFiUkNOZjY1U2pTZXAvN2dK?=
 =?utf-8?B?VHFheVltMm1PUHludE9aYzA1eUhEZmhtWVZkdDFrZkphRmJjNzBpcklrUnlz?=
 =?utf-8?B?b0VydHorUk5UdEtiMWRhR0ZicFR6U243b1ZNRlNpeXl1b2pUMW0rZGFVRTNm?=
 =?utf-8?B?SnR1bUFtejNjdk5tUVI5UU9kNjRtSVhvNFg3OHhMUTBIZitwV1NMWkVYeFUv?=
 =?utf-8?B?UURwSktYZkRVREd0ejVxU1VZaWxGZjJkRXpKMVBtSTNSYTFiOUNJdTJ2aVh0?=
 =?utf-8?B?bHA1dm9RckgrU1FVLzZvYTdxclR1OHB2ME9BSy9HR0UxeHNVUFZaUUNrbHhi?=
 =?utf-8?B?dFdKZ1RoaHErOUpCZTF3M2FhT3hUOVpubk11Wk4rZStEWVFTRnVoazJaQU8x?=
 =?utf-8?B?NTBMNkg1SW9HT0pPaW0yY2VDeDJqTWhWK1RoNEU1Rk8ra0lpdTIwS0M5cWpS?=
 =?utf-8?B?V2d3KzIyVEIzcThOQXlCeEhXSk9jaEh4SU5hYUFmdWR2TFc5dDhuWWNMMmNu?=
 =?utf-8?B?b2ZBQnF1S2lMb0hxNGVzSklvdUVIZ0dRN3dkMWdSSnR1eWQzc2pCL0h2RWtY?=
 =?utf-8?B?U2FsYStQU255dXBISmRMMVl4NXk3STJoSWIxcDU5QlgyWC9IN3U2YkVZWlJJ?=
 =?utf-8?B?OVNOdjQ1WHFyUndPb2VmZ3h3a3FDNHBmUlozUHF2UG1RSEl0bDBzY2IvNGxr?=
 =?utf-8?B?Y1k5dEVoenZHYW1NWWwxUHVWbGVsUjNKVGxoV1ZrdzhoSWhJOXNCc2pqZHRI?=
 =?utf-8?B?M0pnL2V6aFJlekxnTXBEamVhaVNnbCtwR3VRbkZwZlcyL1ordUZCbm1uSzU1?=
 =?utf-8?B?NDRUK3k5dGdVeDBDYlNOQmdyRWF1MlVTL3NWblg3TUtWaTVldjB1Z2lKbFIy?=
 =?utf-8?B?bVp3UDdWTWRVdjNvQTdqV0NJa1FiUkx0bCtydDBQMWluY0o3ckZsaC90RnFN?=
 =?utf-8?B?WGEvUDhrUGN3ZnpHYUlLWUZkOWxoNWRSelUzQjFnUElZVi9lUGhnNXJKVVVC?=
 =?utf-8?B?clhYbkduUkFoYVh3aGRMYUZiaWJOWW9SbjNUT2ZMU3hSaUVTTUowREljTHhR?=
 =?utf-8?B?U0lLaEZOcFdGclVBamNMRElCaWhTZEZEK2dBTmMwVkxGSzFCY054M0d4Z3JY?=
 =?utf-8?B?UVkranl1OURlelBzUlFUU0NJaFZLUkgrclRJY21SL1hkOGFtVnRzNnk0RCtM?=
 =?utf-8?B?aWYzRGtjbUpITE5vb3JVc0ZlWVdHcVlTSEVldFlYTVg3TW1jblNXRzdiSTJt?=
 =?utf-8?B?NmJGalZ1dWxQRVRjMUkwTllRTVB2U2RpRWRYNk4ySXA2VEx0MVV6eEx0dC94?=
 =?utf-8?B?M1B5YjdVUlFZNHVpSXhlZEcwUXdEdmRrZk1tYXoxVU1QUi9YZDVmTVQyY0dR?=
 =?utf-8?B?S24vWG0ySi8vcVMzMEM2V3Z3bVFOS0djVVdvb3p4eE5yNmMzcXh0T0F3ZUpU?=
 =?utf-8?B?c2NjVFB2NFozT0JwdUhzbzVDamhUeTA5cDRwTXFxdzZ2VERrSkJYTVV1eTZR?=
 =?utf-8?B?clVnbWlLQVZUUlNvL3RmNW4vaHV0SmJMOE1xM1I2SG8vdzA5b1ZmYXI4cFpD?=
 =?utf-8?B?eDIrUVpRQTEyVmJCNmJmNmRGWUt5Vy9lRlNucXl1cUkwdWZ3YmZGblUzSUlk?=
 =?utf-8?B?YmcxNXF3L2wzbFNYZmdQa2NRZ0xoeEJCVG1aNG9vWkR5NEg2WVptV2l4eXZr?=
 =?utf-8?B?QmZvczBlKzUxR0lhVnBuOE1FSXJSM21CTy80QUlieEhOcTRLSkdXdnlSR0lt?=
 =?utf-8?B?NnZNbVk2aXNxc2FHZStnZGxERkpnK29zSkRzN0xUZ3ptUFEyeE5XOVJpYldw?=
 =?utf-8?B?SXY2STFzVkhHUU5Ub1MxbndZcmx3c2hsZFEzRUFHalFJRi9wSk5RSlN4QXBN?=
 =?utf-8?B?UVAzSlhhOE92WlRlRStwOFhjVlB5TG9YUXBma1dPMWUrRDhORW10bXYyYzA0?=
 =?utf-8?Q?Z3Nw3ZSmiboC/tKQ=3D?=
X-Exchange-RoutingPolicyChecked: n3KBT5NDLcd+FDg81jV9+zBWnLRAWmTeDpO8QZgHHl23YHzRU9JUTKCc/cHq0X6P20x+11MF5liaonPI3z6wSSzNYQqy8MX65EMn5kKVjXMbKxtgblAgbCocStzEpmNFYeWUsJKv4cqOdXeQvLqNSrRV9BwdKRM+tTRrDtCyOPhFbT+IUXKaZcapOyRBVPLkbnYO7OtzXt4bJVAprV2ZsvXEoAkKtn1Q0ZVFeq2r1FpIkS7NbLWN/896ZIWlITgiMu2KzD8sBx+QA56+Je3pUhJxh6FaHd8osj+ipeT+V2JFTledMFDVM17m8yIZZxWG2JmamNeI6sHS/sNgeyFeXA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d4174359-86fe-40f6-4a9b-08df545e57cb
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:33:48.7776 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NXuHS2kgxPhfgV/wcvNkQqSxAOkLiXBMIzgAQoKPVxPvNFo99hiirbqq2kv1S9PfUDjU2h791WiqEJejPXblfchkqi+lhc9RtXtoaDlJ81Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6427
X-OriginatorOrg: intel.com
X-BeenThere: intel-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel graphics driver community testing & development
 <intel-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-gfx>
List-Post: <mailto:intel-gfx@lists.freedesktop.org>
List-Help: <mailto:intel-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-gfx>,
 <mailto:intel-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-gfx" <intel-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All wait_for()/wait_for_us()/wait_for_atomic()/wait_for_atomic_us()
call sites across the driver have been converted to the core
poll_timeout_us()/poll_timeout_us_atomic() macros from <linux/iopoll.h>.
There are no remaining includers of i915_wait_util.h, so remove it.

The checks from the old macros are not carried over:
_WAIT_FOR_ATOMIC_CHECK(), the CONFIG_DRM_I915_DEBUG warning
that a wait_for_atomic() caller really is in atomic context,
and the BUILD_BUG_ON()s requiring a constant timeout in
wait_for_us()/wait_for_atomic_us() and at most 50 ms in the latter.
poll_timeout_us() still has might_sleep_if(), which covers the sleeping
side.

This completes the refactor suggested in commit 65805c2ed74e ("drm/i915:
split out i915_wait_util.h").

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 drivers/gpu/drm/i915/i915_wait_util.h | 119 --------------------------
 1 file changed, 119 deletions(-)
 delete mode 100644 drivers/gpu/drm/i915/i915_wait_util.h

diff --git a/drivers/gpu/drm/i915/i915_wait_util.h b/drivers/gpu/drm/i915/i915_wait_util.h
deleted file mode 100644
index e1ed7921ec70..000000000000
--- a/drivers/gpu/drm/i915/i915_wait_util.h
+++ /dev/null
@@ -1,119 +0,0 @@
-/* SPDX-License-Identifier: MIT */
-/* Copyright © 2025 Intel Corporation */
-
-#ifndef __I915_WAIT_UTIL_H__
-#define __I915_WAIT_UTIL_H__
-
-#include <linux/compiler.h>
-#include <linux/delay.h>
-#include <linux/ktime.h>
-#include <linux/sched/clock.h>
-#include <linux/smp.h>
-
-/*
- * __wait_for - magic wait macro
- *
- * Macro to help avoid open coding check/wait/timeout patterns. Note that it's
- * important that we check the condition again after having timed out, since the
- * timeout could be due to preemption or similar and we've never had a chance to
- * check the condition before the timeout.
- */
-#define __wait_for(OP, COND, US, Wmin, Wmax) ({ \
-	const ktime_t end__ = ktime_add_ns(ktime_get_raw(), 1000ll * (US)); \
-	long wait__ = (Wmin); /* recommended min for usleep is 10 us */	\
-	int ret__;							\
-	might_sleep();							\
-	for (;;) {							\
-		const bool expired__ = ktime_after(ktime_get_raw(), end__); \
-		/* Guarantee COND check prior to timeout */		\
-		barrier();						\
-		OP;							\
-		if (COND) {						\
-			ret__ = 0;					\
-			break;						\
-		}							\
-		if (expired__) {					\
-			ret__ = -ETIMEDOUT;				\
-			break;						\
-		}							\
-		usleep_range(wait__, wait__ * 2);			\
-		if (wait__ < (Wmax))					\
-			wait__ <<= 1;					\
-	}								\
-	ret__;								\
-})
-
-#define _wait_for(COND, US, Wmin, Wmax)	__wait_for(, (COND), (US), (Wmin), \
-						   (Wmax))
-#define wait_for(COND, MS)		_wait_for((COND), (MS) * 1000, 10, 1000)
-
-/*
- * If CONFIG_PREEMPT_COUNT is disabled, in_atomic() always reports false.
- * On PREEMPT_RT the context isn't becoming atomic because it is used in an
- * interrupt handler or because a spinlock_t is acquired. This leads to
- * warnings which don't occur otherwise and therefore the check is disabled.
- */
-#if IS_ENABLED(CONFIG_DRM_I915_DEBUG) && IS_ENABLED(CONFIG_PREEMPT_COUNT) && !defined(CONFIG_PREEMPT_RT)
-# define _WAIT_FOR_ATOMIC_CHECK(ATOMIC) WARN_ON_ONCE((ATOMIC) && !in_atomic())
-#else
-# define _WAIT_FOR_ATOMIC_CHECK(ATOMIC) do { } while (0)
-#endif
-
-#define _wait_for_atomic(COND, US, ATOMIC) \
-({ \
-	int cpu, ret, timeout = (US) * 1000; \
-	u64 base; \
-	_WAIT_FOR_ATOMIC_CHECK(ATOMIC); \
-	if (!(ATOMIC)) { \
-		preempt_disable(); \
-		cpu = smp_processor_id(); \
-	} \
-	base = local_clock(); \
-	for (;;) { \
-		u64 now = local_clock(); \
-		if (!(ATOMIC)) \
-			preempt_enable(); \
-		/* Guarantee COND check prior to timeout */ \
-		barrier(); \
-		if (COND) { \
-			ret = 0; \
-			break; \
-		} \
-		if (now - base >= timeout) { \
-			ret = -ETIMEDOUT; \
-			break; \
-		} \
-		cpu_relax(); \
-		if (!(ATOMIC)) { \
-			preempt_disable(); \
-			if (unlikely(cpu != smp_processor_id())) { \
-				timeout -= now - base; \
-				cpu = smp_processor_id(); \
-				base = local_clock(); \
-			} \
-		} \
-	} \
-	ret; \
-})
-
-#define wait_for_us(COND, US) \
-({ \
-	int ret__; \
-	BUILD_BUG_ON(!__builtin_constant_p(US)); \
-	if ((US) > 10) \
-		ret__ = _wait_for((COND), (US), 10, 10); \
-	else \
-		ret__ = _wait_for_atomic((COND), (US), 0); \
-	ret__; \
-})
-
-#define wait_for_atomic_us(COND, US) \
-({ \
-	BUILD_BUG_ON(!__builtin_constant_p(US)); \
-	BUILD_BUG_ON((US) > 50000); \
-	_wait_for_atomic((COND), (US), 1); \
-})
-
-#define wait_for_atomic(COND, MS) wait_for_atomic_us((COND), (MS) * 1000)
-
-#endif /* __I915_WAIT_UTIL_H__ */
-- 
2.56.1

