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
;;;; package views.generic.inventory

(defclass InventoryColumnUtil (JObject)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)))

(defvar InventoryColumnUtil.jcell_instance :jnone)
(defun InventoryColumnUtil.jstatic_instance ()
  (when (eq InventoryColumnUtil.jcell_instance :jnone) (setq InventoryColumnUtil.jcell_instance nil) (setq InventoryColumnUtil.jcell_instance (InventoryColumnUtil.jnew_0)))
  InventoryColumnUtil.jcell_instance)
(defun InventoryColumnUtil.jset_instance (value) (setq InventoryColumnUtil.jcell_instance value))
(gv-define-simple-setter InventoryColumnUtil.jstatic_instance InventoryColumnUtil.jset_instance)

(defun InventoryColumnUtil.jnew_0 ()
  (let ((this (make-instance 'InventoryColumnUtil)))
    (InventoryColumnUtil.jinit_0 this)
    this))

(defun InventoryColumnUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
  this)

    
(defun InventoryColumnUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InventoryColumnUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getColumnWhereLike_3) (cl-defgeneric jm_getColumnWhereLike_3 (this p1 p2 p3)))
(cl-defmethod jm_getColumnWhereLike_3 ((this InventoryColumnUtil) l_inventoryEntity l_category l_column)
  (let (l_keywords l_vectorOfHashMaps l_size l_hashMap l_categoryName l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Start Category: " l_category) this "getKeywords")
        (setf l_keywords (BasicArrayListD.jnew_0))
        (setf l_vectorOfHashMaps (jm_getAllRows_0 l_inventoryEntity))
        (setf l_size (jm_size_0 l_vectorOfHashMaps))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_hashMap (jm_get_1 l_vectorOfHashMaps l_index))
            (setf l_categoryName (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_CATEGORY)))
            (if (and (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_categoryName)) (JR.startsWith l_categoryName l_category))
                (progn
                (jm_add_1 l_keywords (jm_get_1 l_hashMap l_column)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_keywords))))


(JR.classPackage "InventoryColumnUtil" "views.generic.inventory")

