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
;;;; package admin.taghelpers

(defclass InventoryItemViewParentTagHelper (JObject)
  ())

(defvar InventoryItemViewParentTagHelper.jcell_instance :jnone)
(defun InventoryItemViewParentTagHelper.jstatic_instance ()
  (when (eq InventoryItemViewParentTagHelper.jcell_instance :jnone) (setq InventoryItemViewParentTagHelper.jcell_instance nil) (setq InventoryItemViewParentTagHelper.jcell_instance (InventoryItemViewParentTagHelper.jnew_0)))
  InventoryItemViewParentTagHelper.jcell_instance)
(defun InventoryItemViewParentTagHelper.jset_instance (value) (setq InventoryItemViewParentTagHelper.jcell_instance value))
(gv-define-simple-setter InventoryItemViewParentTagHelper.jstatic_instance InventoryItemViewParentTagHelper.jset_instance)

(defun InventoryItemViewParentTagHelper.jnew_0 ()
  (let ((this (make-instance 'InventoryItemViewParentTagHelper)))
    (InventoryItemViewParentTagHelper.jinit_0 this)
    this))

(defun InventoryItemViewParentTagHelper.jinit_0 (this)
  this)

    
(defun InventoryItemViewParentTagHelper.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InventoryItemViewParentTagHelper.jstatic_instance)))))

    
(unless (fboundp 'jm_getInventoryItemView_1) (cl-defgeneric jm_getInventoryItemView_1 (this p1)))
(cl-defmethod jm_getInventoryItemView_1 ((this InventoryItemViewParentTagHelper) l_inventoryTag)
  (let (l_validationViewHelper l_viewObject l_stringBuffer)
    (cl-block jreturn
        (if (not (null l_inventoryTag))
            (progn
            (jm_checkForValidationViewHelper_1 this (jm_getHelper_0 l_inventoryTag))
            (setf l_validationViewHelper (jm_getHelper_0 l_inventoryTag))
            (setf l_viewObject (jm_getViewObject_0 l_validationViewHelper))
            (if (/= (jm_getTypeId_0 l_viewObject) (InventoryItemView.jstatic_TYPE_ID))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Must have ")
                (jm_append_1 l_stringBuffer "InventoryItemView and not: ")
                (jm_append_1 l_stringBuffer (JR.className (jm_getHelper_0 l_inventoryTag)))
                (JR.throw (JR.newException "Exception" (jm_toString_0 l_stringBuffer)))))
            (cl-return-from jreturn l_viewObject))
            (progn
            (JR.throw (JR.newException "Exception" "Must have parent tag.")))))))

    
(unless (fboundp 'jm_getDownloadableInventoryItemView_1) (cl-defgeneric jm_getDownloadableInventoryItemView_1 (this p1)))
(cl-defmethod jm_getDownloadableInventoryItemView_1 ((this InventoryItemViewParentTagHelper) l_inventoryTag)
  (let (l_validationViewHelper l_viewObject l_stringBuffer)
    (cl-block jreturn
        (if (not (null l_inventoryTag))
            (progn
            (jm_checkForValidationViewHelper_1 this (jm_getHelper_0 l_inventoryTag))
            (setf l_validationViewHelper (jm_getHelper_0 l_inventoryTag))
            (setf l_viewObject (jm_getViewObject_0 l_validationViewHelper))
            (if (/= (jm_getTypeId_0 l_viewObject) (DownloadableInventoryItemView.jstatic_TYPE_ID))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Must have ")
                (jm_append_1 l_stringBuffer "DownloadableInventoryItemView and not: ")
                (jm_append_1 l_stringBuffer (JR.className (jm_getHelper_0 l_inventoryTag)))
                (JR.throw (JR.newException "Exception" (jm_toString_0 l_stringBuffer)))))
            (cl-return-from jreturn l_viewObject))
            (progn
            (JR.throw (JR.newException "Exception" "Must have parent tag.")))))))

    
(unless (fboundp 'jm_getRequestMapInterface_1) (cl-defgeneric jm_getRequestMapInterface_1 (this p1)))
(cl-defmethod jm_getRequestMapInterface_1 ((this InventoryItemViewParentTagHelper) l_inventoryTag)
  (let (l_validationViewHelper l_viewObject l_stringBuffer)
    (cl-block jreturn
        (if (not (null l_inventoryTag))
            (progn
            (jm_checkForValidationViewHelper_1 this (jm_getHelper_0 l_inventoryTag))
            (setf l_validationViewHelper (jm_getHelper_0 l_inventoryTag))
            (setf l_viewObject (jm_getViewObject_0 l_validationViewHelper))
            (if (and (/= (jm_getTypeId_0 l_viewObject) (InventoryItemView.jstatic_TYPE_ID)) (/= (jm_getTypeId_0 l_viewObject) (DownloadableInventoryItemView.jstatic_TYPE_ID)))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Must have ")
                (jm_append_1 l_stringBuffer "specific TYPE_ID and not: ")
                (jm_append_1 l_stringBuffer (JR.className (jm_getHelper_0 l_inventoryTag)))
                (JR.throw (JR.newException "Exception" (jm_toString_0 l_stringBuffer)))))
            (cl-return-from jreturn l_viewObject))
            (progn
            (JR.throw (JR.newException "Exception" "Must have parent tag.")))))))

    
(unless (fboundp 'jm_checkForValidationViewHelper_1) (cl-defgeneric jm_checkForValidationViewHelper_1 (this p1)))
(cl-defmethod jm_checkForValidationViewHelper_1 ((this InventoryItemViewParentTagHelper) l_helperObject)
  (let (l_stringBuffer)
    (cl-block jreturn
        (if (not (JR.instanceOf l_helperObject 'ValidationViewHelper))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Must have ")
            (jm_append_1 l_stringBuffer "ValidationViewHelper")
            (jm_append_1 l_stringBuffer "and not: ")
            (jm_append_1 l_stringBuffer (JR.className l_helperObject))
            (JR.throw (JR.newException "Exception" (jm_toString_0 l_stringBuffer))))))))


(JR.classPackage "InventoryItemViewParentTagHelper" "admin.taghelpers")

