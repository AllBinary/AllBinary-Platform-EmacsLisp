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
;;;; package views.admin.inventory.download

(defclass EditValidationView (DownloadableInventoryItemView)
  ((f_downloadItemId :initform nil)))

(JR.registerInterfaces (quote EditValidationView) (quote (ValidationComponentInterface )))

    
(defun EditValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'EditValidationView)))
    (EditValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun EditValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DownloadableInventoryItemView" 2 this l_transformInfoInterface (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
     nil)
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this EditValidationView))
  (let (l_hashMap)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 (RequestParams.jnew_1 (JR.lexicalField this 'f_request))))
        (if (null l_hashMap)
            (progn
            (JR.throw (JR.newException "Exception" "No Request Params Found"))))
        (setf (JR.lexicalField this 'f_id) (jm_get_1 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID)))
        (setf (JR.lexicalField this 'f_downloadItemId) (jm_get_1 l_hashMap (DownloadItemData.jstatic_ID))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this EditValidationView))
  (let (l_downloadable l_downloadItemsEntity l_vector)
    (cl-block jreturn
        (if (or (null (JR.lexicalField this 'f_id)) (not (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_id))))
            (progn
            (cl-return-from jreturn nil)))
        (setf (JR.lexicalField this 'f_itemInterface) (jm_getItem_1 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_id)))
        (if (null (JR.lexicalField this 'f_itemInterface))
            (progn
            (cl-return-from jreturn nil)))
        (setf l_downloadable (Integer.jm_parseInt_1 (jm_getDownloads_0 (JR.lexicalField this 'f_itemInterface))))
        (if (/= l_downloadable 0)
            (progn
            (setf l_downloadItemsEntity (jm_getDownloadItemsEntityInstance_0 (DownloadItemsEntityFactory.jm_getInstance_0)))
            (setf l_vector (jm_getForItem_2 l_downloadItemsEntity (JR.lexicalField this 'f_id) (JR.lexicalField this 'f_downloadItemId)))
            (if (/= (jm_size_0 l_vector) 1)
                (progn
                (cl-return-from jreturn nil)))
            (setf (JR.lexicalField this 'f_downloadableItem) (jm_get_1 l_vector 0)))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this EditValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this EditValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this EditValidationView))
  (let (l_stringBuffer l_downloadable)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (if (or (null (JR.lexicalField this 'f_id)) (not (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_id))))
            (progn
            (jm_append_1 l_stringBuffer "Id is not valid.<br />")))
        (if (null (jm_getItem_1 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) (JR.lexicalField this 'f_id)))
            (progn
            (jm_append_1 l_stringBuffer "Item does not exist.<br />")))
        (setf l_downloadable (Integer.jm_parseInt_1 (jm_getDownloads_0 (JR.lexicalField this 'f_itemInterface))))
        (if (/= l_downloadable 0)
            (progn
            (if (null (JR.lexicalField this 'f_downloadableItem))
                (progn
                (jm_append_1 l_stringBuffer "DownloadableItem does not exist for item.<br />"))))
            (progn
            (jm_append_1 l_stringBuffer "Item should not have DownloadableItem.<br />")))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this EditValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote DownloadableInventoryItemView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "EditValidationView" "DownloadableInventoryItemView")
(JR.inheritStatics "EditValidationView" "ValidationComponentInterface")


(JR.classPackage "EditValidationView" "views.admin.inventory.download")

