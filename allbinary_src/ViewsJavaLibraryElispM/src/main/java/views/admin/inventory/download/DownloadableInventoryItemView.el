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

(defclass DownloadableInventoryItemView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)
   (f_request :initform nil)
   (f_id :initform nil)
   (f_itemInterface :initform nil)
   (f_downloadableItem :initform nil)
   (f_requestHashMap :initform nil)))

(JR.registerInterfaces (quote DownloadableInventoryItemView) (quote (RequestMapInterface )))

(defvar DownloadableInventoryItemView.jcell_TYPE_ID :jnone)
(defun DownloadableInventoryItemView.jstatic_TYPE_ID ()
  (when (eq DownloadableInventoryItemView.jcell_TYPE_ID :jnone) (setq DownloadableInventoryItemView.jcell_TYPE_ID 0) (setq DownloadableInventoryItemView.jcell_TYPE_ID 11))
  DownloadableInventoryItemView.jcell_TYPE_ID)
(defun DownloadableInventoryItemView.jset_TYPE_ID (value) (setq DownloadableInventoryItemView.jcell_TYPE_ID value))
(gv-define-simple-setter DownloadableInventoryItemView.jstatic_TYPE_ID DownloadableInventoryItemView.jset_TYPE_ID)

    
(defun DownloadableInventoryItemView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'DownloadableInventoryItemView)))
    (DownloadableInventoryItemView.jinit_1 this l_transformInfoInterface)
    this))

(defun DownloadableInventoryItemView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 this)))
        (jm_getFormData_0 this)))
  this)

    
(defun DownloadableInventoryItemView.jnew_2 (l_transformInfoInterface l_empty)
  (let ((this (make-instance 'DownloadableInventoryItemView)))
    (DownloadableInventoryItemView.jinit_2 this l_transformInfoInterface l_empty)
    this))

(defun DownloadableInventoryItemView.jinit_2 (this l_transformInfoInterface l_empty)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0))
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 (jm_getPageContext_0 this)))))
  this)

    
(unless (fboundp 'jm_getTypeId_0) (cl-defgeneric jm_getTypeId_0 (this)))
(cl-defmethod jm_getTypeId_0 ((this DownloadableInventoryItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DownloadableInventoryItemView.jstatic_TYPE_ID)))))

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this DownloadableInventoryItemView))
  (let ()
    (cl-block jreturn
        (jm_setRequestHashMap_1 this (jm_toHashMap_0 (MultipartRequestParams.jnew_1 (JR.lexicalField this 'f_request))))
        (setf (JR.lexicalField this 'f_id) (jm_get_1 (jm_getRequestHashMap_0 this) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this DownloadableInventoryItemView))
  (let (l_vector)
    (cl-block jreturn
        (setf l_vector (BasicArrayListD.jnew_0))
        (if (not (null (JR.lexicalField this 'f_downloadableItem)))
            (progn
            (jm_add_1 l_vector (DownloadableItemView.jnew_1 (JR.lexicalField this 'f_downloadableItem)))))
        (jm_addDomNodeInterface_1 this (BasicItemView.jnew_2 (JR.lexicalField this 'f_itemInterface) l_vector)))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this DownloadableInventoryItemView))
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

    
(unless (fboundp 'jm_processFile_1) (cl-defgeneric jm_processFile_1 (this p1)))
(cl-defmethod jm_processFile_1 ((this DownloadableInventoryItemView) l_fileItem)
  (let (l_fileName l_fullPath l_itemResourceFile l_stringBuffer l_file l_byteArray)
    (cl-block jreturn
        (setf l_fileName (jm_getName_0 l_fileItem))
        (setf l_fullPath (jm_getItemFilePath_0 this))
        (setf l_itemResourceFile (AbFile.jm_createAbFile_1 l_fullPath))
        (jm_mkdir_0 l_itemResourceFile)
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer l_fullPath)
        (jm_append_1 l_stringBuffer l_fileName)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "FileName: " l_fileName) this "processFile()")
        (setf l_file (AbFile.jm_createAbFile_1 (jm_toString_0 l_stringBuffer)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_getPath_0 l_file) this "processFiles()")
        (jm_createNewFile_0 l_file)
        (setf l_byteArray (jm_get_0 l_fileItem))
        (jm_write_2 (FileUtil.jm_getInstance_0) (ByteArrayInputStream.jnew_1 l_byteArray) l_file))))

    
(unless (fboundp 'jm_unzip_1) (cl-defgeneric jm_unzip_1 (this p1)))
(cl-defmethod jm_unzip_1 ((this DownloadableInventoryItemView) l_fileItem)
  (let (l_fileName l_fullPath l_stringBuffer l_file)
    (cl-block jreturn
        (setf l_fileName (jm_getName_0 l_fileItem))
        (setf l_fullPath (jm_getItemFilePath_0 this))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer l_fullPath)
        (jm_append_1 l_stringBuffer l_fileName)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "FileName: " l_fileName) this "unzip()")
        (setf l_file (AbFile.jm_createAbFile_1 (jm_toString_0 l_stringBuffer)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_getPath_0 l_file) this "unzip()")
        (jm_unzip_3 (ZipFileUtil.jm_getInstance_0) l_fullPath l_file l_fileName))))

    
(unless (fboundp 'jm_getItemFilePath_0) (cl-defgeneric jm_getItemFilePath_0 (this)))
(cl-defmethod jm_getItemFilePath_0 ((this DownloadableInventoryItemView))
  (let (l_storeFrontInterface l_filePathData l_stringBuffer)
    (cl-block jreturn
        (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
        (setf l_filePathData (FilePathData.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
        (jm_append_1 l_stringBuffer (jm_getCurrentHostNamePath_0 l_storeFrontInterface))
        (jm_append_1 l_stringBuffer (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface)))
        (jm_appendchar_1 l_stringBuffer (slot-value l_filePathData 'f_SEPARATORCHAR))
        (jm_append_1 l_stringBuffer (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))
        (jm_appendchar_1 l_stringBuffer (slot-value l_filePathData 'f_SEPARATORCHAR))
        (jm_append_1 l_stringBuffer (jm_getId_0 (JR.lexicalField this 'f_downloadableItem)))
        (jm_appendchar_1 l_stringBuffer (slot-value l_filePathData 'f_SEPARATORCHAR))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_setRequestHashMap_1) (cl-defgeneric jm_setRequestHashMap_1 (this p1)))
(cl-defmethod jm_setRequestHashMap_1 ((this DownloadableInventoryItemView) l_requestHashMap)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_requestHashMap) l_requestHashMap))))

    
(unless (fboundp 'jm_getRequestHashMap_0) (cl-defgeneric jm_getRequestHashMap_0 (this)))
(cl-defmethod jm_getRequestHashMap_0 ((this DownloadableInventoryItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_requestHashMap)))))

    
(unless (fboundp 'jm_getDownloadableItem_0) (cl-defgeneric jm_getDownloadableItem_0 (this)))
(cl-defmethod jm_getDownloadableItem_0 ((this DownloadableInventoryItemView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_downloadableItem)))))
(JR.inheritStatics "DownloadableInventoryItemView" "HttpStoreComponentView")
(JR.inheritStatics "DownloadableInventoryItemView" "RequestMapInterface")


(JR.classPackage "DownloadableInventoryItemView" "views.admin.inventory.download")

