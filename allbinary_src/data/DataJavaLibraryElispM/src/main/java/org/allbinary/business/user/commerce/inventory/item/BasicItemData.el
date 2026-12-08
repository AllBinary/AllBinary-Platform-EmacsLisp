;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.business.user.commerce.inventory.item

(defclass BasicItemData (JObject)
  ((f_ITEM :initform nil)
   (f_TOTAL :initform nil)
   (f_ID :initform nil)
   (f_NUMBER :initform nil)
   (f_INBASKETS :initform nil)
   (f_WEIGHT :initform nil)
   (f_NEWORUSED :initform nil)
   (f_SUMMARY :initform nil)
   (f_DISTRIBUTOR :initform nil)
   (f_IDUSEDBYDISTRIBUTOR :initform nil)
   (f_PRODUCEDBY :initform nil)
   (f_PRODUCTIONDATE :initform nil)
   (f_STARTPRODUCTIONDATE :initform nil)
   (f_DESCRIPTION :initform nil)
   (f_KEYWORDS :initform nil)
   (f_CATEGORY :initform nil)
   (f_TYPE :initform nil)
   (f_IMAGE :initform nil)
   (f_SMALLIMAGE :initform nil)
   (f_MEDIUMIMAGE :initform nil)
   (f_LARGEIMAGE :initform nil)
   (f_PRICE :initform nil)
   (f_COMMENT :initform nil)
   (f_CUSTOMS :initform nil)
   (f_DOWNLOADS :initform nil)
   (f_GROUPS :initform nil)
   (f_OPTIONS :initform nil)
   (f_PERMISSIONS :initform nil)
   (f_SPECIALS :initform nil)))

(defvar BasicItemData.jcell_instance :jnone)
(defun BasicItemData.jstatic_instance ()
  (when (eq BasicItemData.jcell_instance :jnone) (setq BasicItemData.jcell_instance nil) (setq BasicItemData.jcell_instance (BasicItemData.jnew_0)))
  BasicItemData.jcell_instance)
(defun BasicItemData.jset_instance (value) (setq BasicItemData.jcell_instance value))
(gv-define-simple-setter BasicItemData.jstatic_instance BasicItemData.jset_instance)

(defun BasicItemData.jnew_0 ()
  (let ((this (make-instance 'BasicItemData)))
    (BasicItemData.jinit_0 this)
    this))

(defun BasicItemData.jinit_0 (this)
    (setf (slot-value this 'f_ITEM) "BASICITEM")
    (setf (slot-value this 'f_TOTAL) "BASICITEM_TOTAL")
    (setf (slot-value this 'f_ID) "BASICITEM_ID")
    (setf (slot-value this 'f_NUMBER) "BASICITEM_NUMBER")
    (setf (slot-value this 'f_INBASKETS) "BASICITEM_IN_BASKETS")
    (setf (slot-value this 'f_WEIGHT) "BASICITEM_WEIGHT")
    (setf (slot-value this 'f_NEWORUSED) "BASICITEM_NEW_OR_USED")
    (setf (slot-value this 'f_SUMMARY) "BASICITEM_SUMMARY")
    (setf (slot-value this 'f_DISTRIBUTOR) "BASICITEM_DISTRIBUTOR")
    (setf (slot-value this 'f_IDUSEDBYDISTRIBUTOR) "BASICITEM_IDUSEDBYDISTRIBUTOR")
    (setf (slot-value this 'f_PRODUCEDBY) "BASICITEM_PRODUCEDBY")
    (setf (slot-value this 'f_PRODUCTIONDATE) "BASICITEM_PRODUCTIONDATE")
    (setf (slot-value this 'f_STARTPRODUCTIONDATE) "BASICITEM_STARTPRODUCTIONDATE")
    (setf (slot-value this 'f_DESCRIPTION) "BASICITEM_DESCRIPTION")
    (setf (slot-value this 'f_KEYWORDS) "BASICITEM_KEYWORDS")
    (setf (slot-value this 'f_CATEGORY) "BASICITEM_CATEGORY")
    (setf (slot-value this 'f_TYPE) "BASICITEM_TYPE")
    (setf (slot-value this 'f_IMAGE) "BASICITEM_IMG")
    (setf (slot-value this 'f_SMALLIMAGE) "BASICITEM_SMALL_IMG")
    (setf (slot-value this 'f_MEDIUMIMAGE) "BASICITEM_MEDIUM_IMG")
    (setf (slot-value this 'f_LARGEIMAGE) "BASICITEM_LARGE_IMG")
    (setf (slot-value this 'f_PRICE) "BASICITEM_PRICE")
    (setf (slot-value this 'f_COMMENT) "BASICITEM_COMMENT")
    (setf (slot-value this 'f_CUSTOMS) "BASICITEM_CUSTOMS")
    (setf (slot-value this 'f_DOWNLOADS) "BASICITEM_DOWNLOADS")
    (setf (slot-value this 'f_GROUPS) "BASICITEM_GROUPS")
    (setf (slot-value this 'f_OPTIONS) "BASICITEM_OPTIONS")
    (setf (slot-value this 'f_PERMISSIONS) "BASICITEM_PERMISSIONS")
    (setf (slot-value this 'f_SPECIALS) "BASICITEM_SPECIALS")
  this)

    
(defun BasicItemData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicItemData.jstatic_instance)))))


(JR.classPackage "BasicItemData" "org.allbinary.business.user.commerce.inventory.item")

