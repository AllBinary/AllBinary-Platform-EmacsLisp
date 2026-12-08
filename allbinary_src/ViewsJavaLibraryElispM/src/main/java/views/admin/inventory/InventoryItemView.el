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
;;;; package views.admin.inventory

(defclass InventoryItemView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_request :initform nil)
   (f_imageFileName :initform nil)
   (f_mediaData :initform nil)
   (f_itemInterface :initform nil)
   (f_downloadableItemVector :initform nil)
   (f_requestHashMap :initform nil)))

(JR.registerInterfaces (quote InventoryItemView) (quote (RequestMapInterface )))

(defvar InventoryItemView.jcell_TYPE_ID :jnone)
(defun InventoryItemView.jstatic_TYPE_ID ()
  (when (eq InventoryItemView.jcell_TYPE_ID :jnone) (setq InventoryItemView.jcell_TYPE_ID 0) (setq InventoryItemView.jcell_TYPE_ID 10))
  InventoryItemView.jcell_TYPE_ID)
(defun InventoryItemView.jset_TYPE_ID (value) (setq InventoryItemView.jcell_TYPE_ID value))
(gv-define-simple-setter InventoryItemView.jstatic_TYPE_ID InventoryItemView.jset_TYPE_ID)

    
(defun InventoryItemView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'InventoryItemView)))
    (InventoryItemView.jinit_1 this l_transformInfoInterface)
    this))

(defun InventoryItemView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 this)))
        (jm_getFormData_0 this)))
  this)

    
(defun InventoryItemView.jnew_2 (l_transformInfoInterface l_empty)
  (let ((this (make-instance 'InventoryItemView)))
    (InventoryItemView.jinit_2 this l_transformInfoInterface l_empty)
    this))

(defun InventoryItemView.jinit_2 (this l_transformInfoInterface l_empty)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 this)))))
  this)

    
(unless (fboundp 'jm_getTypeId_0) (cl-defgeneric jm_getTypeId_0 (this)))
(cl-defmethod jm_getTypeId_0 ((this InventoryItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InventoryItemView.jstatic_TYPE_ID)))))

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this InventoryItemView))
  (let (l_imageFileItemObject l_fileItem l_pathData l_pathUtil l_stringBuffer)
    (cl-block jreturn
        (jm_setRequestHashMap_1 this (jm_toHashMap_0 (MultipartRequestParams.jnew_1 (JR.lexicalField this 'f_request))))
        (setf l_imageFileItemObject (jm_get_1 (jm_getRequestHashMap_0 this) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IMAGE)))
        (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_imageFileItemObject)
            (progn
            (setf l_fileItem l_imageFileItemObject)
            (if (and (not (null l_fileItem)) (> (jm_getSize_0 l_fileItem) 1))
                (progn
                (setf (JR.lexicalField this 'f_imageFileName) (jm_generateFileName_1 (HttpRequestUtil.jm_getInstance_0) (jm_getName_0 l_fileItem)))
                (setf l_pathData (AbPathData.jm_getInstance_0))
                (setf l_pathUtil (PathUtil.jm_getInstance_0))
                (setf (JR.lexicalField this 'f_mediaData) (MediaData.jm_get_1 (jm_getExtension_1 l_pathData (JR.lexicalField this 'f_imageFileName))))
                (setf (JR.lexicalField this 'f_imageFileName) (jm_getWithoutExtension_1 l_pathUtil (JR.lexicalField this 'f_imageFileName)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "Uploaded File Data: ")
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_imageFileName))
                    (jm_append_1 l_stringBuffer " Extension: ")
                    (jm_append_1 l_stringBuffer (jm_getName_0 (JR.lexicalField this 'f_mediaData)))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "getFormData()")))))))
        (setf (JR.lexicalField this 'f_itemInterface) (BasicItem.jnew_1 (jm_getRequestHashMap_0 this))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this InventoryItemView))
  (let (l_vector l_downloadableItem l_size l_index)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (setf l_downloadableItem nil)
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_downloadableItemVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_downloadableItem (jm_get_1 (JR.lexicalField this 'f_downloadableItemVector) l_index))
            (jm_add_1 l_vector (DownloadableItemView.jnew_1 l_downloadableItem)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (jm_addDomNodeInterface_1 this (BasicItemView.jnew_2 (JR.lexicalField this 'f_itemInterface) l_vector)))))

    
(unless (fboundp 'jm_getItemInterface_0) (cl-defgeneric jm_getItemInterface_0 (this)))
(cl-defmethod jm_getItemInterface_0 ((this InventoryItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_itemInterface)))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this InventoryItemView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processImageFiles_0) (cl-defgeneric jm_processImageFiles_0 (this)))
(cl-defmethod jm_processImageFiles_0 ((this InventoryItemView))
  (let (l_set l_fieldNameArray l_size l_fieldName l_storeFrontInterface l_inventoryUploadMediaUtil l_fileItem l_index)
    (cl-block jreturn
        (setf l_set (jm_keySet_0 (jm_getRequestHashMap_0 this)))
        (setf l_fieldNameArray (jm_toArray_0 l_set))
        (setf l_size (length l_fieldNameArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_fieldName (aref l_fieldNameArray l_index))
            (if (= (JR.compareTo l_fieldName (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IMAGE)) 0)
                (progn
                (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
                (setf l_inventoryUploadMediaUtil (InventoryUploadMediaUtil.jnew_2 l_storeFrontInterface (JR.lexicalField this 'f_itemInterface)))
                (setf l_fileItem (jm_get_1 (jm_getRequestHashMap_0 this) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IMAGE)))
                (setf (JR.lexicalField this 'f_itemInterface) (jm_saveFiles_3 l_inventoryUploadMediaUtil (jm_get_0 l_fileItem) (JR.lexicalField this 'f_imageFileName) (JR.lexicalField this 'f_mediaData))))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_setRequestHashMap_1) (cl-defgeneric jm_setRequestHashMap_1 (this p1)))
(cl-defmethod jm_setRequestHashMap_1 ((this InventoryItemView) l_requestHashMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_requestHashMap) l_requestHashMap))))

    
(unless (fboundp 'jm_getRequestHashMap_0) (cl-defgeneric jm_getRequestHashMap_0 (this)))
(cl-defmethod jm_getRequestHashMap_0 ((this InventoryItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_requestHashMap)))))
(JR.inheritStatics "InventoryItemView" "HttpStoreComponentView")
(JR.inheritStatics "InventoryItemView" "RequestMapInterface")


(JR.classPackage "InventoryItemView" "views.admin.inventory")

