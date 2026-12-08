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

(defclass AddFileValidationView (InventoryItemView)
  ((f_logUtil :initform nil)
   (f_basicItemData :initform nil)))

(JR.registerInterfaces (quote AddFileValidationView) (quote (ValidationComponentInterface )))

(defvar AddFileValidationView.jcell_ADDPRODUCT :jnone)
(defun AddFileValidationView.jstatic_ADDPRODUCT ()
  (when (eq AddFileValidationView.jcell_ADDPRODUCT :jnone) (setq AddFileValidationView.jcell_ADDPRODUCT nil) (setq AddFileValidationView.jcell_ADDPRODUCT "Add Product"))
  AddFileValidationView.jcell_ADDPRODUCT)
(defun AddFileValidationView.jset_ADDPRODUCT (value) (setq AddFileValidationView.jcell_ADDPRODUCT value))
(gv-define-simple-setter AddFileValidationView.jstatic_ADDPRODUCT AddFileValidationView.jset_ADDPRODUCT)

(defvar AddFileValidationView.jcell_NEXTSTEP :jnone)
(defun AddFileValidationView.jstatic_NEXTSTEP ()
  (when (eq AddFileValidationView.jcell_NEXTSTEP :jnone) (setq AddFileValidationView.jcell_NEXTSTEP nil) (setq AddFileValidationView.jcell_NEXTSTEP (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_NEXT) " Step")))
  AddFileValidationView.jcell_NEXTSTEP)
(defun AddFileValidationView.jset_NEXTSTEP (value) (setq AddFileValidationView.jcell_NEXTSTEP value))
(gv-define-simple-setter AddFileValidationView.jstatic_NEXTSTEP AddFileValidationView.jset_NEXTSTEP)

    
(defun AddFileValidationView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'AddFileValidationView)))
    (AddFileValidationView.jinit_1 this l_transformInfoInterface)
    this))

(defun AddFileValidationView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "InventoryItemView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicItemData) (BasicItemData.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this AddFileValidationView))
  (let (l_command l_stringBuffer l_basicItemValidation l_storeFrontInterface l_fullCategory l_categoryFile l_imageFileItemObject l_fileItem l_fileName l_size)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_command (jm_get_1 (jm_getRequestHashMap_0 this) (GLOBALS2.jstatic_ADMINCOMMAND)))
            (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_command) (and (/= (JR.compareTo l_command (AddFileValidationView.jstatic_ADDPRODUCT)) 0) (/= (JR.compareTo l_command (AddFileValidationView.jstatic_NEXTSTEP)) 0)))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "Invalid AdminCommand: ")
                    (jm_append_1 l_stringBuffer l_command)
                    (jm_append_1 l_stringBuffer " must be: ")
                    (jm_append_1 l_stringBuffer (AddFileValidationView.jstatic_ADDPRODUCT))
                    (jm_append_1 l_stringBuffer " or ")
                    (jm_append_1 l_stringBuffer (AddFileValidationView.jstatic_NEXTSTEP))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (setf l_basicItemValidation (BasicItemValidation.jnew_1 (JR.lexicalField this 'f_itemInterface)))
            (if (eq (jm_isValid_0 l_basicItemValidation) nil)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_validationInfo_0 l_basicItemValidation) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))
            (jm_setCategory_1 (JR.lexicalField this 'f_itemInterface) (JR.concat (jm_getCategoryPath_0 l_storeFrontInterface) (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface))))
            (setf l_fullCategory (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (URLGLOBALS.jm_getWebappPath_0)) (jm_getCurrentHostNamePath_0 l_storeFrontInterface)) (jm_getCategory_0 (JR.lexicalField this 'f_itemInterface)))))
            (setf l_categoryFile (AbFile.jm_createAbFile_1 l_fullCategory))
            (if (not (jm_isDirectory_0 l_categoryFile))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Category Does Not Exist: " l_fullCategory) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (if (not (null (jm_getItem_1 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Item Already Exists" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (setf l_imageFileItemObject (jm_get_1 (jm_getRequestHashMap_0 this) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IMAGE)))
            (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_imageFileItemObject)
                (progn
                (setf l_fileItem l_imageFileItemObject)
                (setf l_fileName (jm_getName_0 l_fileItem))
                (setf l_size (jm_getSize_0 l_fileItem))
                (HttpFileUploadUtil.jm_log_1 l_fileItem)
                (if (eq (jm_isValid_2 this l_fileName l_size) nil)
                    (progn
                    (cl-return-from jreturn nil)))))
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
  (let (l_stringBuffer l_command l_basicItemValidation l_storeFrontInterface l_fullCategory l_categoryFile l_anyType l_fileItem l_fileName l_fileItemFieldName l_size)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_command (jm_get_1 (jm_getRequestHashMap_0 this) (GLOBALS2.jstatic_ADMINCOMMAND)))
            (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_command) (and (/= (JR.compareTo l_command (AddFileValidationView.jstatic_ADDPRODUCT)) 0) (/= (JR.compareTo l_command (AddFileValidationView.jstatic_NEXTSTEP)) 0)))
                (progn
                (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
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
                (jm_append_1 l_stringBuffer " does not exist.<br />")))
            (condition-case jcaught (progn
                (if (not (null (jm_getItem_1 (jm_getInventoryEntityInstance_0 (InventoryEntityFactory.jm_getInstance_0)) (jm_getId_0 (JR.lexicalField this 'f_itemInterface)))))
                    (progn
                    (jm_append_1 l_stringBuffer "Id is already in use. Refresh the page for a valid id.<br/>")))) (error (cond
 ((JR.catchMatches jcaught (quote (MoneyException ))) (let ((l_e (JR.caught jcaught)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Existing Item With MoneyException" this "validationInfo()"))))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf l_anyType (jm_get_1 (jm_getRequestHashMap_0 this) (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IMAGE)))
            (if (jm_isValid_1 (HttpFileUploadUtil.jm_getInstance_0) l_anyType)
                (progn
                (setf l_fileItem l_anyType)
                (setf l_fileName (jm_getName_0 l_fileItem))
                (setf l_fileItemFieldName (jm_getFieldName_0 l_fileItem))
                (setf l_size (jm_getSize_0 l_fileItem))
                (jm_validationInfo_4 this l_stringBuffer l_fileName l_fileItemFieldName l_size)))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Getting Validation Info"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isValid_2) (cl-defgeneric jm_isValid_2 (this p1 p2)))
(cl-defmethod jm_isValid_2 ((this AddFileValidationView) l_fileName l_size)
  (let (l_fileData l_stringBuffer l_pathData l_extension l_uploadMedia)
    (cl-block jreturn
        (setf l_fileData (FileData.jm_getInstance_0))
        (if (> l_size (JR.i64 (slot-value l_fileData 'f_MINIMAGEFILESIZE)))
            (progn
            (if (< l_size (JR.i64 (slot-value l_fileData 'f_MAXIMAGEFILESIZE)))
                (progn
                (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) l_fileName (slot-value l_fileData 'f_MINLEN) (slot-value l_fileData 'f_MAXLEN)))
                    (progn
                    (cl-return-from jreturn nil))
                    (progn
                    (setf l_pathData (AbPathData.jm_getInstance_0))
                    (setf l_extension (jm_getExtension_1 l_pathData l_fileName))
                    (setf l_uploadMedia (UploadMediaSingleton.jm_getInstance_0))
                    (if (and (not (jm_isWriterSupported_1 l_uploadMedia l_extension)) (not (jm_isReaderSupported_1 l_uploadMedia l_extension)))
                        (progn
                        (cl-return-from jreturn nil))))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "File Size To Large: ")
                    (jm_appendlong_1 l_stringBuffer l_size)
                    (jm_append_1 l_stringBuffer ">")
                    (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MAXIMAGEFILESIZE))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
                (cl-return-from jreturn nil)))
            (jm_processImageFiles_0 this))
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "File Size To Small: ")
                (jm_appendlong_1 l_stringBuffer l_size)
                (jm_append_1 l_stringBuffer ">")
                (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MINIMAGEFILESIZE))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_IS_VALID))))
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_validationInfo_4) (cl-defgeneric jm_validationInfo_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_validationInfo_4 ((this AddFileValidationView) l_stringBuffer l_fileName l_fileItemFieldName l_size)
  (let (l_fileData l_pathData l_extension l_uploadMedia)
    (cl-block jreturn
        (setf l_fileData (FileData.jm_getInstance_0))
        (if (> l_size (JR.i64 (slot-value l_fileData 'f_MINIMAGEFILESIZE)))
            (progn
            (if (= (JR.compareTo l_fileItemFieldName (slot-value (JR.lexicalField this 'f_basicItemData) 'f_IMAGE)) 0)
                (progn
                (if (< l_size (JR.i64 (slot-value l_fileData 'f_MAXIMAGEFILESIZE)))
                    (progn
                    (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) l_fileName (slot-value l_fileData 'f_MINLEN) (slot-value l_fileData 'f_MAXLEN)))
                        (progn
                        (jm_append_1 l_stringBuffer "FileName must be >")
                        (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MINLEN))
                        (jm_append_1 l_stringBuffer " and <")
                        (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MAXLEN))
                        (jm_append_1 l_stringBuffer "<br/>"))
                        (progn
                        (setf l_pathData (AbPathData.jm_getInstance_0))
                        (setf l_extension (jm_getExtension_1 l_pathData l_fileName))
                        (setf l_uploadMedia (UploadMediaSingleton.jm_getInstance_0))
                        (if (and (not (jm_isWriterSupported_1 l_uploadMedia l_extension)) (not (jm_isReaderSupported_1 l_uploadMedia l_extension)))
                            (progn
                            (jm_append_1 l_stringBuffer "Image type: ")
                            (jm_append_1 l_stringBuffer l_extension)
                            (jm_append_1 l_stringBuffer " not supported.<br />"))))))
                    (progn
                    (jm_append_1 l_stringBuffer "Image File Is To Large. ")
                    (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MINIMAGEFILESIZE))
                    (jm_append_1 l_stringBuffer " < > ")
                    (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MAXIMAGEFILESIZE))
                    (jm_append_1 l_stringBuffer "<br/>"))))))
            (progn
            (jm_append_1 l_stringBuffer "Image File Is To Small. ")
            (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MINIMAGEFILESIZE))
            (jm_append_1 l_stringBuffer " < > ")
            (jm_appendint_1 l_stringBuffer (slot-value l_fileData 'f_MAXIMAGEFILESIZE))
            (jm_append_1 l_stringBuffer "<br/>"))))))

    
(unless (fboundp 'jm_getTransformInfoInterface_0) (cl-defgeneric jm_getTransformInfoInterface_0 (this)))
(cl-defmethod jm_getTransformInfoInterface_0 ((this AddFileValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote InventoryItemView) (function jm_getTransformInfoInterface_0) this)))))
(JR.inheritStatics "AddFileValidationView" "InventoryItemView")
(JR.inheritStatics "AddFileValidationView" "ValidationComponentInterface")


(JR.classPackage "AddFileValidationView" "views.admin.inventory")

