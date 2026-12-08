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

(defclass AddFileValidationView (DownloadableInventoryItemView)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)))

(JR.registerInterfaces (quote AddFileValidationView) (quote (ValidationComponentInterface )))

(defvar AddFileValidationView.jcell_ADDPRODUCT :jnone)
(defun AddFileValidationView.jstatic_ADDPRODUCT ()
  (when (eq AddFileValidationView.jcell_ADDPRODUCT :jnone) (setq AddFileValidationView.jcell_ADDPRODUCT nil) (setq AddFileValidationView.jcell_ADDPRODUCT "Finish"))
  AddFileValidationView.jcell_ADDPRODUCT)
(defun AddFileValidationView.jset_ADDPRODUCT (value) (setq AddFileValidationView.jcell_ADDPRODUCT value))
(gv-define-simple-setter AddFileValidationView.jstatic_ADDPRODUCT AddFileValidationView.jset_ADDPRODUCT)

(defvar AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE :jnone)
(defun AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE ()
  (when (eq AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE :jnone) (setq AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE nil) (setq AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE "Add Another"))
  AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE)
(defun AddFileValidationView.jset_ADDANOTHERDOWNLOADABLE (value) (setq AddFileValidationView.jcell_ADDANOTHERDOWNLOADABLE value))
(gv-define-simple-setter AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE AddFileValidationView.jset_ADDANOTHERDOWNLOADABLE)

    
(defun AddFileValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'AddFileValidationView)))
    (AddFileValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun AddFileValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DownloadableInventoryItemView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this AddFileValidationView))
  (let (l_command l_inventoryEntity l_storeFrontInterface l_fullCategory l_categoryFile l_downloadableFileObject l_fileItem l_fileName l_size l_licenseFileObject l_extraFilesObject l_hashMap l_licenseObject l_fileObject l_downloadableItemValidation)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_command (jm_get_1 (jm_getRequestHashMap_0 this) (GLOBALS2.jstatic_ADMINCOMMAND)))
            (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_command) (and (/= (JR.compareTo l_command (AddFileValidationView.jstatic_ADDPRODUCT)) 0) (/= (JR.compareTo l_command (AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE)) 0)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Invalid AdminCommand=" l_command) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (condition-case jcaught (progn
                (setf l_inventoryEntity (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)))
                (setf (JR.lexicalField this 'f_itemInterface) (jm_getItem_1 l_inventoryEntity (JR.lexicalField this 'f_id)))) (error (cond
 ((JR.catchMatches jcaught (quote (MoneyException ))) (let ((l_e (JR.caught jcaught)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) "Existing Item With MoneyException" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e))))) (t (signal (car jcaught) (cdr jcaught))))))
            (if (null (JR.lexicalField this 'f_itemInterface))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Item Does Not Exist" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (if (eq (jm_isValid_0 (BasicItemValidation.jnew_1 (JR.lexicalField this 'f_itemInterface))) nil)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "BasicItem is not valid" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
            (setf l_fullCategory (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (URLGLOBALS.jm_getWebappPath_0)) (jm_getCurrentHostNamePath_0 l_storeFrontInterface)) (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface)))))
            (setf l_categoryFile (AbFile.jm_createAbFile_1 l_fullCategory))
            (if (not (jm_isDirectory_0 l_categoryFile))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Category Does Not Exist: " l_fullCategory) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (setf l_downloadableFileObject (jm_get_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_FILE)))
            (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_downloadableFileObject)
                (progn
                (setf l_fileItem l_downloadableFileObject)
                (setf l_fileName (jm_getName_0 l_fileItem))
                (setf l_size (jm_getSize_0 l_fileItem))
                (HttpFileUploadUtil.jm_log_1 l_fileItem)
                (if (eq (jm_isValid_2 this l_fileName l_size) nil)
                    (progn
                    (cl-return-from jreturn nil))
                    (progn
                    (jm_processFile_1 this l_fileItem)
                    (jm_put_2 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_SIZE) (JR.str l_size)))))
                (progn
                (jm_remove_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_FILE))))
            (setf l_licenseFileObject (jm_get_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_LICENSE_FILE)))
            (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_licenseFileObject)
                (progn
                (setf l_fileItem l_licenseFileObject)
                (setf l_fileName (jm_getName_0 l_fileItem))
                (setf l_size (jm_getSize_0 l_fileItem))
                (HttpFileUploadUtil.jm_log_1 l_fileItem)
                (if (eq (jm_isValid_2 this l_fileName l_size) nil)
                    (progn
                    nil)
                    (progn
                    (jm_processFile_1 this l_fileItem))))
                (progn
                (jm_remove_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_LICENSE_FILE))))
            (setf l_extraFilesObject (jm_get_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_EXTRA_FILES)))
            (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_extraFilesObject)
                (progn
                (setf l_fileItem l_extraFilesObject)
                (setf l_fileName (jm_getName_0 l_fileItem))
                (setf l_size (jm_getSize_0 l_fileItem))
                (HttpFileUploadUtil.jm_log_1 l_fileItem)
                (if (eq (jm_isValid_2 this l_fileName l_size) nil)
                    (progn
                    nil)
                    (progn
                    (jm_processFile_1 this l_fileItem)
                    (jm_unzip_1 this l_fileItem))))
                (progn
                (jm_remove_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_EXTRA_FILES))))
            (setf l_hashMap (jm_getRequestHashMap_0 this))
            (jm_put_2 l_hashMap (slot-value (JR.lexicalField this 'f_basicItemData) 'f_ID) (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))
            (setf l_licenseObject (jm_get_1 l_hashMap (DownloadItemData.jstatic_LICENSE_FILE)))
            (if (not (null l_licenseObject))
                (progn
                (jm_put_2 l_hashMap (DownloadItemData.jstatic_LICENSE_FILE) (jm_getName_0 l_licenseObject)))
                (progn
                (jm_put_2 l_hashMap (DownloadItemData.jstatic_LICENSE_FILE) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
            (setf l_fileObject (jm_get_1 l_hashMap (DownloadItemData.jstatic_FILE)))
            (if (not (null l_fileObject))
                (progn
                (jm_put_2 l_hashMap (DownloadItemData.jstatic_FILE) (jm_getName_0 l_fileObject)))
                (progn
                (jm_put_2 l_hashMap (DownloadItemData.jstatic_FILE) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
            (setf (JR.lexicalField this 'f_downloadableItem) (DownloadableItem.jnew_1 l_hashMap))
            (setf l_downloadableItemValidation (DownloadableItemValidation.jnew_1 (JR.lexicalField this 'f_downloadableItem)))
            (if (eq (jm_isValid_0 l_downloadableItemValidation) nil)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "DownloadableItem is not valid" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception in validation" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this AddFileValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this AddFileValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this AddFileValidationView))
  (let (l_stringBuffer l_command l_ITEM_NOT_FOUND l_basicItemValidation l_storeFrontInterface l_fullCategory l_categoryFile l_downloadableFileObject l_fileItem l_fileName l_size l_licenseFileObject l_extraFilesObject l_downloadableItemValidation l_log)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_command (jm_get_1 (jm_getRequestHashMap_0 this) (GLOBALS2.jstatic_ADMINCOMMAND)))
            (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_command) (and (/= (JR.compareTo l_command (AddFileValidationView.jstatic_ADDPRODUCT)) 0) (/= (JR.compareTo l_command (AddFileValidationView.jstatic_ADDANOTHERDOWNLOADABLE)) 0)))
                (progn
                (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
            (if (null (JR.lexicalField this 'f_itemInterface))
                (progn
                (setf l_ITEM_NOT_FOUND "Item Does Not Exist")
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_ITEM_NOT_FOUND this "validationInfo()")))
                (cl-return-from jreturn l_ITEM_NOT_FOUND)))
            (setf l_basicItemValidation (BasicItemValidation.jnew_1 (JR.lexicalField this 'f_itemInterface)))
            (if (eq (jm_isValid_0 l_basicItemValidation) nil)
                (progn
                (jm_append_1 l_stringBuffer (jm_validationInfo_0 l_basicItemValidation))
                (jm_append_1 l_stringBuffer "<br/>")))
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
            (setf l_fullCategory (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (URLGLOBALS.jm_getWebappPath_0)) (jm_getCurrentHostNamePath_0 l_storeFrontInterface)) (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface)))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Category: " l_fullCategory) this "validationInfo()")))
            (setf l_categoryFile (AbFile.jm_createAbFile_1 l_fullCategory))
            (if (not (jm_isDirectory_0 l_categoryFile))
                (progn
                (jm_append_1 l_stringBuffer "Category ")
                (jm_append_1 l_stringBuffer (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface)))
                (jm_append_1 l_stringBuffer " does not exist.")
                (jm_append_1 l_stringBuffer "<br />")))
            (setf l_downloadableFileObject (jm_get_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_FILE)))
            (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_downloadableFileObject)
                (progn
                (setf l_fileItem l_downloadableFileObject)
                (setf l_fileName (jm_getName_0 l_fileItem))
                (setf l_size (jm_getSize_0 l_fileItem))
                (jm_validationInfo_3 this l_stringBuffer l_fileName l_size))
                (progn
                (jm_append_1 l_stringBuffer "Download File Missing")
                (jm_append_1 l_stringBuffer "<br/>")))
            (setf l_licenseFileObject (jm_get_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_LICENSE_FILE)))
            (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_licenseFileObject)
                (progn
                (setf l_fileItem l_licenseFileObject)
                (setf l_fileName (jm_getName_0 l_fileItem))
                (setf l_size (jm_getSize_0 l_fileItem))
                (jm_validationInfo_3 this l_stringBuffer l_fileName l_size))
                (progn
                nil))
            (setf l_extraFilesObject (jm_get_1 (jm_getRequestHashMap_0 this) (DownloadItemData.jstatic_EXTRA_FILES)))
            (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_extraFilesObject)
                (progn
                (setf l_fileItem l_extraFilesObject)
                (setf l_fileName (jm_getName_0 l_fileItem))
                (setf l_size (jm_getSize_0 l_fileItem))
                (jm_validationInfo_3 this l_stringBuffer l_fileName l_size))
                (progn
                nil))
            (if (not (null (JR.lexicalField this 'f_downloadableItem)))
                (progn
                (setf l_downloadableItemValidation (DownloadableItemValidation.jnew_1 (JR.lexicalField this 'f_downloadableItem)))
                (if (eq (jm_isValid_0 l_downloadableItemValidation) nil)
                    (progn
                    (setf l_log (jm_validationInfo_0 l_downloadableItemValidation))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_log this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                    (jm_append_1 l_stringBuffer l_log)
                    (jm_append_1 l_stringBuffer "<br/>")))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isValid_2) (cl-defgeneric jm_isValid_2 (this p1 p2)))
(cl-defmethod jm_isValid_2 ((this AddFileValidationView) l_fileName l_size)
  (let (l_fileData l_stringBuffer)
    (cl-block jreturn
        (setf l_fileData (FileData.jm_getInstance_0))
        (if (> l_size (JR.i64 (slot-value l_fileData 'f_MINDOWNLOADABLEFILESIZE)))
            (progn
            (if (< l_size (JR.i64 (slot-value l_fileData 'f_MAXDOWNLOADABLEFILESIZE)))
                (progn
                (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) l_fileName (slot-value l_fileData 'f_MINLEN) (slot-value l_fileData 'f_MAXLEN)))
                    (progn
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                        (progn
                        (setf l_stringBuffer (StringMaker.jnew_0))
                        (jm_append_1 l_stringBuffer "File name is not valid: ")
                        (jm_append_1 l_stringBuffer l_fileName)
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                    (cl-return-from jreturn nil))
                    (progn
                    nil)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "File Size To Large: ")
                    (jm_appendlong_1 l_stringBuffer l_size)
                    (jm_append_1 l_stringBuffer ">")
                    (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MAXDOWNLOADABLEFILESIZE))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil))))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "File Size To Small: ")
                (jm_appendlong_1 l_stringBuffer l_size)
                (jm_append_1 l_stringBuffer ">")
                (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MINDOWNLOADABLEFILESIZE))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_validationInfo_3) (cl-defgeneric jm_validationInfo_3 (this p1 p2 p3)))
(cl-defmethod jm_validationInfo_3 ((this AddFileValidationView) l_stringBuffer l_fileName l_size)
  (let (l_fileData)
    (cl-block jreturn
        (setf l_fileData (FileData.jm_getInstance_0))
        (if (> l_size (JR.i64 (slot-value l_fileData 'f_MINDOWNLOADABLEFILESIZE)))
            (progn
            (if (< l_size (JR.i64 (slot-value l_fileData 'f_MAXDOWNLOADABLEFILESIZE)))
                (progn
                (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) l_fileName (slot-value l_fileData 'f_MINLEN) (slot-value l_fileData 'f_MAXLEN)))
                    (progn
                    (jm_append_1 l_stringBuffer "File Name must be more than ")
                    (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MINLEN))
                    (jm_append_1 l_stringBuffer " and less than ")
                    (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MAXLEN))
                    (jm_append_1 l_stringBuffer " characters in length: ")
                    (jm_append_1 l_stringBuffer l_fileName)
                    (jm_append_1 l_stringBuffer "<br/>"))
                    (progn
                    nil)))
                (progn
                (jm_append_1 l_stringBuffer "File Is Not The Right Size. ")
                (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MINDOWNLOADABLEFILESIZE))
                (jm_append_1 l_stringBuffer "< >")
                (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MAXDOWNLOADABLEFILESIZE))
                (jm_append_1 l_stringBuffer "<br/>"))))))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this AddFileValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote DownloadableInventoryItemView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "AddFileValidationView" "DownloadableInventoryItemView")
(JR.inheritStatics "AddFileValidationView" "ValidationComponentInterface")


(JR.classPackage "AddFileValidationView" "views.admin.inventory.download")

