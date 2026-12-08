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
;;;; package org.allbinary.business.context.modules.storefront

(defclass StoreFront (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_directory :initform nil)
   (f_stringUtil :initform nil)
   (f_abPathUtil :initform nil)
   (f_name :initform nil)
   (f_basketName :initform nil)
   (f_homeHostName :initform nil)
   (f_homeHostNamePath :initform nil)
   (f_hostName :initform nil)
   (f_hostNamePath :initform nil)
   (f_testHomeHostName :initform nil)
   (f_testHomeHostNamePath :initform nil)
   (f_testHostName :initform nil)
   (f_testHostNamePath :initform nil)
   (f_imagePath :initform nil)
   (f_staticPath :initform nil)
   (f_categoryPath :initform nil)
   (f_inventoryControl :initform nil)
   (f_contextConfigurationInterface :initform nil)
   (f_subStores :initform nil)
   (f_tagLocation :initform nil)
   (f_packageLocation :initform nil)
   (f_ftp :initform nil)
   (f_ftpPath :initform nil)
   (f_ftpUserName :initform nil)
   (f_ftpPassword :initform nil)
   (f_testFtp :initform nil)
   (f_testFtpPath :initform nil)
   (f_testFtpUserName :initform nil)
   (f_testFtpPassword :initform nil)
   (f_timeCreated :initform nil)
   (f_lastModified :initform nil)
   (f_MINCHAR :initform 0)
   (f_MINSTORENAMELENGTH :initform 0)
   (f_MAXCHAR :initform 0)
   (f_EMPTY_STRING :initform nil)
   (f_ONE_EMPTY_STRING_ARRAY :initform nil)))

(JR.registerInterfaces (quote StoreFront) (quote (StoreFrontInterface )))

(defvar StoreFront.jcell_RESOURCES :jnone)
(defun StoreFront.jstatic_RESOURCES ()
  (when (eq StoreFront.jcell_RESOURCES :jnone) (setq StoreFront.jcell_RESOURCES nil) (setq StoreFront.jcell_RESOURCES (JR.concat " Resources" (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))))
  StoreFront.jcell_RESOURCES)
(defun StoreFront.jset_RESOURCES (value) (setq StoreFront.jcell_RESOURCES value))
(gv-define-simple-setter StoreFront.jstatic_RESOURCES StoreFront.jset_RESOURCES)

    
(defun StoreFront.jnew_0 ()
  (let ((this (make-instance 'StoreFront)))
    (StoreFront.jinit_0 this)
    this))

(defun StoreFront.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abPathUtil) (AbPathUtil.jm_getInstance_0))
    (setf (slot-value this 'f_name) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_basketName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_homeHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_homeHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_hostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_hostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testHomeHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testHomeHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_imagePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_staticPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_categoryPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_inventoryControl) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_subStores) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_tagLocation) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_packageLocation) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftp) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftpPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_ftpUserName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftpPassword) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtp) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtpPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testFtpUserName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtpPassword) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_timeCreated) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_lastModified) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_MINCHAR) 0)
    (setf (slot-value this 'f_MINSTORENAMELENGTH) 1)
    (setf (slot-value this 'f_MAXCHAR) 255)
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ONE_EMPTY_STRING_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_ONE_EMPTY_STRING_ARRAY))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_contextConfigurationInterface) (ContextConfiguration.jnew_0))))
  this)

    
(defun StoreFront.jnew_1 (l_request)
  (let ((this (make-instance 'StoreFront)))
    (StoreFront.jinit_1 this l_request)
    this))

(defun StoreFront.jinit_1 (this l_request)
  (JR.overload (list
    (list (function StoreFront.jinit_1__1) (list "?" "L:HttpServletRequest"))
    (list (function StoreFront.jinit_1__2) (list "?" "L:HashMap"))) this l_request))

(defun StoreFront.jinit_1__1 (this l_request)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abPathUtil) (AbPathUtil.jm_getInstance_0))
    (setf (slot-value this 'f_name) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_basketName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_homeHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_homeHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_hostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_hostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testHomeHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testHomeHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_imagePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_staticPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_categoryPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_inventoryControl) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_subStores) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_tagLocation) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_packageLocation) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftp) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftpPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_ftpUserName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftpPassword) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtp) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtpPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testFtpUserName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtpPassword) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_timeCreated) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_lastModified) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_MINCHAR) 0)
    (setf (slot-value this 'f_MINSTORENAMELENGTH) 1)
    (setf (slot-value this 'f_MAXCHAR) 255)
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ONE_EMPTY_STRING_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_ONE_EMPTY_STRING_ARRAY))
  (let ()
    (cl-block jreturn
        (jm_getFormData_1 this (jm_toHashMap_0 (RequestParams.jnew_1 l_request)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "TWB- needs update for adding and updating context configuration - currently defaults to admin context config" this "StoreFront")))
        (jm_setContextConfigurationInterface_1 this (jm_getInstance_1 (ContextConfigurationInterfaceFactory.jm_getInstance_0) "Admin"))))
  this)

    
(defun StoreFront.jinit_1__2 (this l_hashMap)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_directory) (Directory.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abPathUtil) (AbPathUtil.jm_getInstance_0))
    (setf (slot-value this 'f_name) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_basketName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_homeHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_homeHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_hostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_hostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testHomeHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testHomeHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testHostName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testHostNamePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_imagePath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_staticPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_categoryPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_inventoryControl) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_subStores) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_tagLocation) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_packageLocation) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftp) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftpPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_ftpUserName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ftpPassword) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtp) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtpPath) (slot-value (JR.lexicalField this 'f_abPathUtil) 'f_NO_ABPATH))
    (setf (slot-value this 'f_testFtpUserName) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_testFtpPassword) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_timeCreated) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_lastModified) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_MINCHAR) 0)
    (setf (slot-value this 'f_MINSTORENAMELENGTH) 1)
    (setf (slot-value this 'f_MAXCHAR) 255)
    (setf (slot-value this 'f_EMPTY_STRING) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_ONE_EMPTY_STRING_ARRAY) (slot-value (StringUtil.jm_getInstance_0) 'f_ONE_EMPTY_STRING_ARRAY))
  (let (l_domDocumentString l_document)
    (cl-block jreturn
        (jm_getFormData_1 this l_hashMap)
        (setf l_domDocumentString (jm_get_1 l_hashMap (slot-value (StoreFrontData.jm_getInstance_0) 'f_CONFIGURATION)))
        (if (null l_domDocumentString)
            (progn
            (setf l_document (DomDocumentHelper.jm_create_1 l_domDocumentString))
            (jm_setContextConfigurationInterface_1 this (jm_getInstance_1 (ContextConfigurationInterfaceFactory.jm_getInstance_0) l_document))))))
  this)

    
(unless (fboundp 'jm_isColumn_1) (cl-defgeneric jm_isColumn_1 (this p1)))
(cl-defmethod jm_isColumn_1 ((this StoreFront) l_columnName)
  (let ()
    (cl-block jreturn
        (if (or (= (JR.compareTo l_columnName (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)) 0) (= (JR.compareTo l_columnName (UserData.jstatic_MAINEMAIL)) 0))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_createPath_2) (cl-defgeneric jm_createPath_2 (this p1 p2)))
(cl-defmethod jm_createPath_2 ((this StoreFront) l_key l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (jm_create_3 this (JR.lexicalField this 'f_EMPTY_STRING) l_key l_hashMap) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_createPath_3) (cl-defgeneric jm_createPath_3 (this p1 p2 p3)))
(cl-defmethod jm_createPath_3 ((this StoreFront) l_append l_key l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPath.jnew_2 (jm_create_3 this l_append l_key l_hashMap) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_get_2) (cl-defgeneric jm_get_2 (this p1 p2)))
(cl-defmethod jm_get_2 ((this StoreFront) l_key l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_create_3 this (JR.lexicalField this 'f_EMPTY_STRING) l_key l_hashMap)))))

    
(unless (fboundp 'jm_create_3) (cl-defgeneric jm_create_3 (this p1 p2 p3)))
(cl-defmethod jm_create_3 ((this StoreFront) l_append l_key l_hashMap)
  (let (l_path)
    (cl-block jreturn
        (setf l_path (jm_get_1 l_hashMap l_key))
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_path)
            (progn
            (cl-return-from jreturn (JR.lexicalField this 'f_EMPTY_STRING)))
            (progn
            (if (jm_isColumn_1 this l_path)
                (progn
                (cl-return-from jreturn (JR.concat (JR.str (jm_get_1 l_hashMap l_path)) l_append)))
                (progn
                (cl-return-from jreturn l_path))))))))

    
(unless (fboundp 'jm_getFormData_1) (cl-defgeneric jm_getFormData_1 (this p1)))
(cl-defmethod jm_getFormData_1 ((this StoreFront) l_storeHashMap)
  (let (l_storeFrontData)
    (cl-block jreturn
        (setf l_storeFrontData (StoreFrontData.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_NAME)))
        (setf (JR.lexicalField this 'f_basketName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_NAME)))
        (setf (JR.lexicalField this 'f_homeHostName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_HOMEHOSTNAME)))
        (setf (JR.lexicalField this 'f_homeHostNamePath) (jm_createPath_2 this (slot-value l_storeFrontData 'f_HOMEHOSTNAMEPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_hostName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_HOSTNAME)))
        (setf (JR.lexicalField this 'f_hostNamePath) (jm_createPath_2 this (slot-value l_storeFrontData 'f_HOSTNAMEPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_testHomeHostName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTHOMEHOSTNAME)))
        (setf (JR.lexicalField this 'f_testHomeHostNamePath) (jm_createPath_2 this (slot-value l_storeFrontData 'f_TESTHOMEHOSTNAMEPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_testHostName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTHOSTNAME)))
        (setf (JR.lexicalField this 'f_testHostNamePath) (jm_createPath_2 this (slot-value l_storeFrontData 'f_TESTHOSTNAMEPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_imagePath) (jm_createPath_3 this (StoreFront.jstatic_RESOURCES) (slot-value l_storeFrontData 'f_IMAGEPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_staticPath) (jm_createPath_3 this (JR.concat " Products" (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)) (slot-value l_storeFrontData 'f_STATICPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_categoryPath) (jm_createPath_3 this (StoreFront.jstatic_RESOURCES) (slot-value l_storeFrontData 'f_CATEGORYPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_inventoryControl) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_INVENTORYCONTROL)))
        (setf (JR.lexicalField this 'f_subStores) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_SUBSTORES)))
        (setf (JR.lexicalField this 'f_tagLocation) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TAGLOCATION)))
        (setf (JR.lexicalField this 'f_packageLocation) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_PACKAGELOCATION)))
        (setf (JR.lexicalField this 'f_ftp) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_FTP)))
        (setf (JR.lexicalField this 'f_ftpPath) (jm_createPath_2 this (slot-value l_storeFrontData 'f_FTPPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_ftpUserName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_FTPUSERNAME)))
        (setf (JR.lexicalField this 'f_ftpPassword) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_FTPPASSWORD)))
        (setf (JR.lexicalField this 'f_testFtp) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTFTP)))
        (setf (JR.lexicalField this 'f_testFtpPath) (jm_createPath_2 this (slot-value l_storeFrontData 'f_TESTFTPPATH) l_storeHashMap))
        (setf (JR.lexicalField this 'f_testFtpUserName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTFTPUSERNAME)))
        (setf (JR.lexicalField this 'f_testFtpPassword) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTFTPPASSWORD)))
        (setf (JR.lexicalField this 'f_timeCreated) (jm_get_1 l_storeHashMap (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)))
        (setf (JR.lexicalField this 'f_lastModified) (jm_get_1 l_storeHashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED))))))

    
(unless (fboundp 'jm_isNameValid_0) (cl-defgeneric jm_isNameValid_0 (this)))
(cl-defmethod jm_isNameValid_0 ((this StoreFront))
  (let (l_isEscapedCharactersContained l_storeNameEscaped l_stringValidationUtil l_isSpacesContained l_hashMap)
    (cl-block jreturn
        (if (not (jm_isValidRequired_3 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_name) (JR.lexicalField this 'f_MINSTORENAMELENGTH) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (setf l_isEscapedCharactersContained nil)
            (setf l_storeNameEscaped (StringEscapeUtils.jm_escapeHtml3_1 (JR.lexicalField this 'f_name)))
            (if (/= (JR.compareTo (JR.lexicalField this 'f_name) l_storeNameEscaped) 0)
                (progn
                (setf l_isEscapedCharactersContained t)))
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (setf l_isSpacesContained nil)
            (if (jm_containsSpaces_1 l_stringValidationUtil (JR.lexicalField this 'f_name))
                (progn
                (setf l_isSpacesContained t)))
            (if (or l_isSpacesContained l_isEscapedCharactersContained)
                (progn
                (setf l_hashMap (SpecialCharacterUtil.jm_getHashMap_0))
                (jm_put_2 l_hashMap (vector (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (JR.lexicalField this 'f_ONE_EMPTY_STRING_ARRAY))
                (setf (JR.lexicalField this 'f_name) (jm_all_1 (Replace.jnew_1 l_hashMap) (JR.lexicalField this 'f_name)))))))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this StoreFront))
  (let (l_valid l_stringValidationUtil)
    (cl-block jreturn
        (setf l_valid t)
        (setf l_valid (jm_isNameValid_0 this))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_basketName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_homeHostName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_homeHostNamePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_hostName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_hostNamePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testHomeHostName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_testHomeHostNamePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testHostName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_testHostNamePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_imagePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_staticPath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_categoryPath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_inventoryControl) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_subStores) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_tagLocation) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_packageLocation) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_ftp) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_ftpPath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_ftpUserName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_ftpPassword) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testFtp) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_testFtpPath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testFtpUserName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testFtpPassword) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_valid nil)))
        (if (eq (jm_booleanValue_0 l_valid) t)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_nameValidationInfo_0) (cl-defgeneric jm_nameValidationInfo_0 (this)))
(cl-defmethod jm_nameValidationInfo_0 ((this StoreFront))
  (let (l_stringValidationUtil l_stringBuffer)
    (cl-block jreturn
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_name) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
            (progn
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer "Name is invalid. Must be < ")
            (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_MAXCHAR))
            (jm_append_1 l_stringBuffer " and > 0 characters.<br>")
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))))
        (cl-return-from jreturn (JR.lexicalField this 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this StoreFront))
  (let (l_stringValidationUtil l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (jm_nameValidationInfo_0 this))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_basketName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer "Basket name is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_MAXCHAR))
                (jm_append_1 l_stringBuffer " and > 0 characters.<br>")))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_homeHostName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer "Home host name is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_MAXCHAR))
                (jm_append_1 l_stringBuffer " and > 0 characters.<br>")))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_homeHostNamePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer "Home host name path is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_MAXCHAR))
                (jm_append_1 l_stringBuffer " and > 0 characters.<br>")))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_hostName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer "Host name is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_MAXCHAR))
                (jm_append_1 l_stringBuffer " and > 0 characters.<br>")))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_hostNamePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer "Host name path is invalid. Must be < ")
                (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_MAXCHAR))
                (jm_append_1 l_stringBuffer " and > 0 characters.<br>")))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testHomeHostName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Test home host name is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_testHomeHostNamePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Test home host name path is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testHostName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Test host name is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_testHostNamePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Test host name path is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_imagePath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Image path is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_staticPath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Static path is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_categoryPath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Category path is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_inventoryControl) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Inventory control is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_subStores) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Sub stores is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_tagLocation) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Tag location is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_packageLocation) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Package location is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_ftp) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Ftp is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_ftpPath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Ftp path is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_ftpUserName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Ftp username is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_ftpPassword) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Ftp password is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testFtp) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Test ftp is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (jm_toString_0 (JR.lexicalField this 'f_testFtpPath)) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Test ftp Path is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testFtpUserName) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Test ftp username is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (if (not (jm_isValidNotRequired_3 l_stringValidationUtil (JR.lexicalField this 'f_testFtpPassword) (JR.lexicalField this 'f_MINCHAR) (JR.lexicalField this 'f_MAXCHAR)))
                (progn
                (jm_append_1 l_stringBuffer (JR.concat (JR.concat "Test ftp password is invalid. Must be < " (JR.str (JR.lexicalField this 'f_MAXCHAR))) " and > 0 characters.<br>"))))
            (cl-return-from jreturn (jm_toString_0 l_stringBuffer))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to generate validation error info" this "validationInfo()" l_e)))
            (cl-return-from jreturn "Error Validating Form"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTestHtmlPath_0) (cl-defgeneric jm_getTestHtmlPath_0 (this)))
(cl-defmethod jm_getTestHtmlPath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (URLGLOBALS.jm_getTestHtmlPath_0) (jm_getCurrentHostNamePath_0 this)))))))

    
(unless (fboundp 'jm_getCurrentHostName_0) (cl-defgeneric jm_getCurrentHostName_0 (this)))
(cl-defmethod jm_getCurrentHostName_0 ((this StoreFront))
  (let (l_location)
    (cl-block jreturn
        (setf l_location (JR.lexicalField this 'f_EMPTY_STRING))
        (if (URLGLOBALS.jm_isTestingMode_0)
            (progn
            (setf l_location (jm_getTestHostName_0 this)))
            (progn
            (setf l_location (jm_getHostName_0 this))))
        (cl-return-from jreturn l_location))))

    
(unless (fboundp 'jm_getCurrentHostNamePath_0) (cl-defgeneric jm_getCurrentHostNamePath_0 (this)))
(cl-defmethod jm_getCurrentHostNamePath_0 ((this StoreFront))
  (let (l_location)
    (cl-block jreturn
        (setf l_location (JR.lexicalField this 'f_EMPTY_STRING))
        (if (URLGLOBALS.jm_isTestingMode_0)
            (progn
            (setf l_location (jm_getTestHostNamePath_0 this)))
            (progn
            (setf l_location (jm_getHostNamePath_0 this))))
        (cl-return-from jreturn l_location))))

    
(unless (fboundp 'jm_getCurrentHomeHostName_0) (cl-defgeneric jm_getCurrentHomeHostName_0 (this)))
(cl-defmethod jm_getCurrentHomeHostName_0 ((this StoreFront))
  (let (l_location)
    (cl-block jreturn
        (setf l_location (JR.lexicalField this 'f_EMPTY_STRING))
        (if (URLGLOBALS.jm_isTestingMode_0)
            (progn
            (setf l_location (jm_getTestHomeHostName_0 this)))
            (progn
            (setf l_location (jm_getHomeHostName_0 this))))
        (cl-return-from jreturn l_location))))

    
(unless (fboundp 'jm_getCurrentHomeHostNamePath_0) (cl-defgeneric jm_getCurrentHomeHostNamePath_0 (this)))
(cl-defmethod jm_getCurrentHomeHostNamePath_0 ((this StoreFront))
  (let (l_location)
    (cl-block jreturn
        (setf l_location (JR.lexicalField this 'f_EMPTY_STRING))
        (if (URLGLOBALS.jm_isTestingMode_0)
            (progn
            (setf l_location (jm_getTestHomeHostNamePath_0 this)))
            (progn
            (setf l_location (jm_getHomeHostNamePath_0 this))))
        (cl-return-from jreturn l_location))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getBasketName_0) (cl-defgeneric jm_getBasketName_0 (this)))
(cl-defmethod jm_getBasketName_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basketName)))))

    
(unless (fboundp 'jm_getHomeHostName_0) (cl-defgeneric jm_getHomeHostName_0 (this)))
(cl-defmethod jm_getHomeHostName_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_homeHostName)))))

    
(unless (fboundp 'jm_getHomeHostNamePath_0) (cl-defgeneric jm_getHomeHostNamePath_0 (this)))
(cl-defmethod jm_getHomeHostNamePath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_homeHostNamePath))))))

    
(unless (fboundp 'jm_getHostName_0) (cl-defgeneric jm_getHostName_0 (this)))
(cl-defmethod jm_getHostName_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hostName)))))

    
(unless (fboundp 'jm_getHostNamePath_0) (cl-defgeneric jm_getHostNamePath_0 (this)))
(cl-defmethod jm_getHostNamePath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_hostNamePath))))))

    
(unless (fboundp 'jm_getTestHomeHostName_0) (cl-defgeneric jm_getTestHomeHostName_0 (this)))
(cl-defmethod jm_getTestHomeHostName_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testHomeHostName)))))

    
(unless (fboundp 'jm_getTestHomeHostNamePath_0) (cl-defgeneric jm_getTestHomeHostNamePath_0 (this)))
(cl-defmethod jm_getTestHomeHostNamePath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_testHomeHostNamePath))))))

    
(unless (fboundp 'jm_getTestHostName_0) (cl-defgeneric jm_getTestHostName_0 (this)))
(cl-defmethod jm_getTestHostName_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testHostName)))))

    
(unless (fboundp 'jm_getTestHostNamePath_0) (cl-defgeneric jm_getTestHostNamePath_0 (this)))
(cl-defmethod jm_getTestHostNamePath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_testHostNamePath))))))

    
(unless (fboundp 'jm_getStaticPath_0) (cl-defgeneric jm_getStaticPath_0 (this)))
(cl-defmethod jm_getStaticPath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_staticPath))))))

    
(unless (fboundp 'jm_getCategoryPath_0) (cl-defgeneric jm_getCategoryPath_0 (this)))
(cl-defmethod jm_getCategoryPath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_categoryPath))))))

    
(unless (fboundp 'jm_getInventoryControl_0) (cl-defgeneric jm_getInventoryControl_0 (this)))
(cl-defmethod jm_getInventoryControl_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inventoryControl)))))

    
(unless (fboundp 'jm_getSubStores_0) (cl-defgeneric jm_getSubStores_0 (this)))
(cl-defmethod jm_getSubStores_0 ((this StoreFront))
  (let (l_tokenizer l_subStoreVector)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_tokenizer (Tokenizer.jnew_1 (slot-value (CommonSeps.jm_getInstance_0) 'f_SEMICOLON)))
            (setf l_subStoreVector (jm_getTokensFromString_2 l_tokenizer (JR.lexicalField this 'f_subStores) (BasicArrayListD.jnew_0)))
            (cl-return-from jreturn l_subStoreVector)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTagLocation_0) (cl-defgeneric jm_getTagLocation_0 (this)))
(cl-defmethod jm_getTagLocation_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tagLocation)))))

    
(unless (fboundp 'jm_getPackageLocation_0) (cl-defgeneric jm_getPackageLocation_0 (this)))
(cl-defmethod jm_getPackageLocation_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_packageLocation)))))

    
(unless (fboundp 'jm_getFtp_0) (cl-defgeneric jm_getFtp_0 (this)))
(cl-defmethod jm_getFtp_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftp)))))

    
(unless (fboundp 'jm_getFtpUserName_0) (cl-defgeneric jm_getFtpUserName_0 (this)))
(cl-defmethod jm_getFtpUserName_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpUserName)))))

    
(unless (fboundp 'jm_getFtpPassword_0) (cl-defgeneric jm_getFtpPassword_0 (this)))
(cl-defmethod jm_getFtpPassword_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpPassword)))))

    
(unless (fboundp 'jm_getTestFtp_0) (cl-defgeneric jm_getTestFtp_0 (this)))
(cl-defmethod jm_getTestFtp_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testFtp)))))

    
(unless (fboundp 'jm_getTestFtpUserName_0) (cl-defgeneric jm_getTestFtpUserName_0 (this)))
(cl-defmethod jm_getTestFtpUserName_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testFtpUserName)))))

    
(unless (fboundp 'jm_getTestFtpPassword_0) (cl-defgeneric jm_getTestFtpPassword_0 (this)))
(cl-defmethod jm_getTestFtpPassword_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testFtpPassword)))))

    
(unless (fboundp 'jm_getFtpPath_0) (cl-defgeneric jm_getFtpPath_0 (this)))
(cl-defmethod jm_getFtpPath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_ftpPath))))))

    
(unless (fboundp 'jm_getTestFtpPath_0) (cl-defgeneric jm_getTestFtpPath_0 (this)))
(cl-defmethod jm_getTestFtpPath_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_testFtpPath))))))

    
(unless (fboundp 'jm_getTimeCreated_0) (cl-defgeneric jm_getTimeCreated_0 (this)))
(cl-defmethod jm_getTimeCreated_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeCreated)))))

    
(unless (fboundp 'jm_getLastModified_0) (cl-defgeneric jm_getLastModified_0 (this)))
(cl-defmethod jm_getLastModified_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastModified)))))

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_value))))

    
(unless (fboundp 'jm_setBasketName_1) (cl-defgeneric jm_setBasketName_1 (this p1)))
(cl-defmethod jm_setBasketName_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basketName) l_value))))

    
(unless (fboundp 'jm_setHomeHostName_1) (cl-defgeneric jm_setHomeHostName_1 (this p1)))
(cl-defmethod jm_setHomeHostName_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_homeHostName) l_value))))

    
(unless (fboundp 'jm_setHomeHostNamePath_1) (cl-defgeneric jm_setHomeHostNamePath_1 (this p1)))
(cl-defmethod jm_setHomeHostNamePath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_homeHostNamePath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_setHostName_1) (cl-defgeneric jm_setHostName_1 (this p1)))
(cl-defmethod jm_setHostName_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hostName) l_value))))

    
(unless (fboundp 'jm_setHostNamePath_1) (cl-defgeneric jm_setHostNamePath_1 (this p1)))
(cl-defmethod jm_setHostNamePath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_hostNamePath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_setTestHomeHostName_1) (cl-defgeneric jm_setTestHomeHostName_1 (this p1)))
(cl-defmethod jm_setTestHomeHostName_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testHomeHostName) l_value))))

    
(unless (fboundp 'jm_setTestHomeHostNamePath_1) (cl-defgeneric jm_setTestHomeHostNamePath_1 (this p1)))
(cl-defmethod jm_setTestHomeHostNamePath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testHomeHostNamePath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_setTestHostName_1) (cl-defgeneric jm_setTestHostName_1 (this p1)))
(cl-defmethod jm_setTestHostName_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testHostName) l_value))))

    
(unless (fboundp 'jm_setTestHostNamePath_1) (cl-defgeneric jm_setTestHostNamePath_1 (this p1)))
(cl-defmethod jm_setTestHostNamePath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testHostNamePath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_setImagePath_1) (cl-defgeneric jm_setImagePath_1 (this p1)))
(cl-defmethod jm_setImagePath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imagePath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_setStaticPath_1) (cl-defgeneric jm_setStaticPath_1 (this p1)))
(cl-defmethod jm_setStaticPath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_staticPath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_setCategoryPath_1) (cl-defgeneric jm_setCategoryPath_1 (this p1)))
(cl-defmethod jm_setCategoryPath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryPath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_setSubStores_1) (cl-defgeneric jm_setSubStores_1 (this p1)))
(cl-defmethod jm_setSubStores_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_subStores) l_value))))

    
(unless (fboundp 'jm_setTagLocation_1) (cl-defgeneric jm_setTagLocation_1 (this p1)))
(cl-defmethod jm_setTagLocation_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tagLocation) l_value))))

    
(unless (fboundp 'jm_setPackageLocation_1) (cl-defgeneric jm_setPackageLocation_1 (this p1)))
(cl-defmethod jm_setPackageLocation_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_packageLocation) l_value))))

    
(unless (fboundp 'jm_setInventoryControl_1) (cl-defgeneric jm_setInventoryControl_1 (this p1)))
(cl-defmethod jm_setInventoryControl_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inventoryControl) l_value))))

    
(unless (fboundp 'jm_getPackageLocation_1) (cl-defgeneric jm_getPackageLocation_1 (this p1)))
(cl-defmethod jm_getPackageLocation_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_packageLocation) l_value))))

    
(unless (fboundp 'jm_setFtp_1) (cl-defgeneric jm_setFtp_1 (this p1)))
(cl-defmethod jm_setFtp_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftp) l_value))))

    
(unless (fboundp 'jm_setFtpUserName_1) (cl-defgeneric jm_setFtpUserName_1 (this p1)))
(cl-defmethod jm_setFtpUserName_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpUserName) l_value))))

    
(unless (fboundp 'jm_setFtpPassword_1) (cl-defgeneric jm_setFtpPassword_1 (this p1)))
(cl-defmethod jm_setFtpPassword_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpPassword) l_value))))

    
(unless (fboundp 'jm_setTestFtp_1) (cl-defgeneric jm_setTestFtp_1 (this p1)))
(cl-defmethod jm_setTestFtp_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testFtp) l_value))))

    
(unless (fboundp 'jm_setTestFtpUserName_1) (cl-defgeneric jm_setTestFtpUserName_1 (this p1)))
(cl-defmethod jm_setTestFtpUserName_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testFtpUserName) l_value))))

    
(unless (fboundp 'jm_setTestFtpPassword_1) (cl-defgeneric jm_setTestFtpPassword_1 (this p1)))
(cl-defmethod jm_setTestFtpPassword_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testFtpPassword) l_value))))

    
(unless (fboundp 'jm_setTimeCreated_1) (cl-defgeneric jm_setTimeCreated_1 (this p1)))
(cl-defmethod jm_setTimeCreated_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_timeCreated) l_value))))

    
(unless (fboundp 'jm_setLastModified_1) (cl-defgeneric jm_setLastModified_1 (this p1)))
(cl-defmethod jm_setLastModified_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lastModified) l_value))))

    
(unless (fboundp 'jm_setFtpPath_1) (cl-defgeneric jm_setFtpPath_1 (this p1)))
(cl-defmethod jm_setFtpPath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ftpPath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_setTestFtpPath_1) (cl-defgeneric jm_setTestFtpPath_1 (this p1)))
(cl-defmethod jm_setTestFtpPath_1 ((this StoreFront) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_testFtpPath) (AbPath.jnew_2 l_value (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))

    
(unless (fboundp 'jm_createDirectories_0) (cl-defgeneric jm_createDirectories_0 (this)))
(cl-defmethod jm_createDirectories_0 ((this StoreFront))
  (let (l_storeAbPath)
    (cl-block jreturn
        (setf l_storeAbPath (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.str (jm_getCurrentHomeHostNamePath_0 this))) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (if (not (jm_create_1 (JR.lexicalField this 'f_directory) l_storeAbPath))
            (progn
            (cl-return-from jreturn nil)))
        (if (not (jm_create_1 (JR.lexicalField this 'f_directory) (AbPath.jnew_2 (JR.i32 (+ l_storeAbPath (jm_getCategoryPath_0 this))) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
            (progn
            (cl-return-from jreturn nil)))
        (if (not (jm_create_1 (JR.lexicalField this 'f_directory) (AbPath.jnew_2 (JR.i32 (+ l_storeAbPath (jm_getStaticPath_0 this))) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
            (progn
            (cl-return-from jreturn nil)))
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_install_2) (cl-defgeneric jm_install_2 (this p1 p2)))
(cl-defmethod jm_install_2 ((this StoreFront) l_current l_total)
  (let (l_stringBuffer l_viewPath l_fromDirectoryAbPath l_fromSpecialDirectoryAbPath l_toDirectoryAbPath l_viewTotal l_installTotal l_file l_halfViewTotal)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (jm_createDirectories_0 this))
                (progn
                (JR.throw (JR.newException "Exception" "Unable to create store directories"))))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
            (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_XSLPATH))
            (setf l_viewPath (jm_toString_0 l_stringBuffer))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer l_viewPath)
            (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_INSTALLPATH))
            (setf l_fromDirectoryAbPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer l_viewPath)
            (jm_append_1 l_stringBuffer "special")
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
            (setf l_fromSpecialDirectoryAbPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
            (jm_append_1 l_stringBuffer l_viewPath)
            (jm_append_1 l_stringBuffer (jm_getName_0 this))
            (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
            (setf l_toDirectoryAbPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (if (= l_current 0)
                (progn
                (if (not (jm_create_1 (JR.lexicalField this 'f_directory) l_toDirectoryAbPath))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "Unable to create store view directory: " (jm_toString_0 l_toDirectoryAbPath))))))))
            (setf l_viewTotal (JR.idiv (JR.i32 (* l_total 85)) 100))
            (setf l_installTotal (JR.idiv (JR.i32 (* l_total 93)) 100))
            (if (< l_current l_viewTotal)
                (progn
                (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_fromSpecialDirectoryAbPath))
                (if (jm_isDirectory_0 l_file)
                    (progn
                    (setf l_halfViewTotal (JR.idiv l_viewTotal 2))
                    (if (< l_current l_halfViewTotal)
                        (progn
                        (jm_installViews_4 this l_fromSpecialDirectoryAbPath l_toDirectoryAbPath l_current l_halfViewTotal))
                        (if (< l_current l_viewTotal)
                        (progn
                        (jm_installViews_4 this l_fromDirectoryAbPath l_toDirectoryAbPath (JR.i32 (- l_current l_halfViewTotal)) (JR.i32 (- l_viewTotal l_halfViewTotal)))))))
                    (progn
                    (jm_installViews_4 this l_fromDirectoryAbPath l_toDirectoryAbPath l_current l_viewTotal))))
                (if (< l_current l_installTotal)
                (progn
                (jm_installResources_3 this l_fromDirectoryAbPath (JR.i32 (- l_current l_viewTotal)) (JR.i32 (- l_installTotal l_viewTotal))))
                (progn
                (jm_installMedia_3 this l_fromDirectoryAbPath (JR.i32 (- l_current l_installTotal)) (JR.i32 (- l_total l_installTotal))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "install()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_installViews_4) (cl-defgeneric jm_installViews_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_installViews_4 ((this StoreFront) l_fromDirectoryAbPath l_toDirectoryAbPath l_current l_total)
  (let ()
    (cl-block jreturn
        (jm_copyDirectoryPortion_6 (FileUtil.jm_getInstance_0) l_fromDirectoryAbPath l_toDirectoryAbPath t nil l_current l_total))))

    
(unless (fboundp 'jm_installResources_3) (cl-defgeneric jm_installResources_3 (this p1 p2 p3)))
(cl-defmethod jm_installResources_3 ((this StoreFront) l_fromDirectoryAbPath l_current l_total)
  (let (l_stringBuffer l_installCategoryAbPath l_categoryAbPath)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_toString_0 l_fromDirectoryAbPath))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer "Resources")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf l_installCategoryAbPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getMainPath_0))
        (jm_append_1 l_stringBuffer (jm_getCurrentHomeHostNamePath_0 this))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer (jm_getCategoryPath_0 this))
        (setf l_categoryAbPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_copyDirectoryPortion_6 (FileUtil.jm_getInstance_0) l_installCategoryAbPath l_categoryAbPath t nil l_current l_total))))

    
(unless (fboundp 'jm_installMedia_3) (cl-defgeneric jm_installMedia_3 (this p1 p2 p3)))
(cl-defmethod jm_installMedia_3 ((this StoreFront) l_fromDirectoryAbPath l_current l_total)
  (let (l_stringBuffer l_viewStoreImagesDirectoryAbPath l_storeAbPath)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer (jm_toString_0 l_fromDirectoryAbPath))
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (jm_append_1 l_stringBuffer (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_TEMPLATEPATH))
        (jm_append_1 l_stringBuffer "images")
        (jm_append_1 l_stringBuffer (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR))
        (setf l_viewStoreImagesDirectoryAbPath (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (setf l_storeAbPath (AbPath.jnew_2 (JR.concat (URLGLOBALS.jm_getWebappPath_0) (JR.str (jm_getCurrentHomeHostNamePath_0 this))) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
        (jm_copyDirectoryPortion_6 (FileUtil.jm_getInstance_0) l_viewStoreImagesDirectoryAbPath l_storeAbPath t nil l_current l_total))))

    
(unless (fboundp 'jm_toVector_0) (cl-defgeneric jm_toVector_0 (this)))
(cl-defmethod jm_toVector_0 ((this StoreFront))
  (let (l_dataVector l_contextConfigurationDomDocumentMapping l_calendar l_time)
    (cl-block jreturn
        (setf l_dataVector (BasicArrayListD.jnew_0))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_name))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_homeHostName))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_homeHostNamePath)))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_hostName))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_hostNamePath)))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_testHomeHostName))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_testHomeHostNamePath)))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_testHostName))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_testHostNamePath)))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_imagePath)))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_staticPath)))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_categoryPath)))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_inventoryControl))
        (setf l_contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.jnew_1 (jm_getContextConfigurationInterface_0 this)))
        (jm_add_1 l_dataVector (jm_toDomDocumentString_0 l_contextConfigurationDomDocumentMapping))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_subStores))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_tagLocation))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_packageLocation))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_ftp))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_ftpPath)))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_ftpUserName))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_ftpPassword))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_testFtp))
        (jm_add_1 l_dataVector (jm_toString_0 (JR.lexicalField this 'f_testFtpPath)))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_testFtpUserName))
        (jm_add_1 l_dataVector (JR.lexicalField this 'f_testFtpPassword))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_add_1 l_dataVector l_time)
        (jm_add_1 l_dataVector l_time)
        (cl-return-from jreturn l_dataVector))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this StoreFront))
  (let (l_storeFrontData l_dataHashMap l_contextConfigurationDomDocumentMapping l_calendar l_time)
    (cl-block jreturn
        (setf l_storeFrontData (StoreFrontData.jm_getInstance_0))
        (setf l_dataHashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_NAME) (JR.lexicalField this 'f_name))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_HOMEHOSTNAME) (JR.lexicalField this 'f_homeHostName))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_HOMEHOSTNAMEPATH) (jm_toString_0 (JR.lexicalField this 'f_homeHostNamePath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_HOSTNAME) (JR.lexicalField this 'f_hostName))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_HOSTNAMEPATH) (jm_toString_0 (JR.lexicalField this 'f_hostNamePath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TESTHOMEHOSTNAME) (JR.lexicalField this 'f_testHomeHostName))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TESTHOMEHOSTNAMEPATH) (jm_toString_0 (JR.lexicalField this 'f_testHomeHostNamePath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TESTHOSTNAME) (JR.lexicalField this 'f_testHostName))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TESTHOSTNAMEPATH) (jm_toString_0 (JR.lexicalField this 'f_testHostNamePath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_IMAGEPATH) (jm_toString_0 (JR.lexicalField this 'f_imagePath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_STATICPATH) (jm_toString_0 (JR.lexicalField this 'f_staticPath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_CATEGORYPATH) (jm_toString_0 (JR.lexicalField this 'f_categoryPath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_INVENTORYCONTROL) (JR.lexicalField this 'f_inventoryControl))
        (setf l_contextConfigurationDomDocumentMapping (ContextConfigurationDomDocumentMapping.jnew_1 (jm_getContextConfigurationInterface_0 this)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_CONFIGURATION) (jm_toDomDocumentString_0 l_contextConfigurationDomDocumentMapping))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_SUBSTORES) (JR.lexicalField this 'f_subStores))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TAGLOCATION) (JR.lexicalField this 'f_tagLocation))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_PACKAGELOCATION) (JR.lexicalField this 'f_packageLocation))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_FTP) (JR.lexicalField this 'f_ftp))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_FTPPATH) (jm_toString_0 (JR.lexicalField this 'f_ftpPath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_FTPUSERNAME) (JR.lexicalField this 'f_ftpUserName))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_FTPPASSWORD) (JR.lexicalField this 'f_ftpPassword))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TESTFTP) (JR.lexicalField this 'f_testFtp))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TESTFTPPATH) (jm_toString_0 (JR.lexicalField this 'f_testFtpPath)))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TESTFTPUSERNAME) (JR.lexicalField this 'f_testFtpUserName))
        (jm_put_2 l_dataHashMap (slot-value l_storeFrontData 'f_TESTFTPPASSWORD) (JR.lexicalField this 'f_testFtpPassword))
        (setf l_calendar (Calendar.jm_getInstance_0))
        (setf l_time (JR.newString (jm_toString_0 (jm_getTimeInMillis_0 l_calendar))))
        (jm_put_2 l_dataHashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED) l_time)
        (cl-return-from jreturn l_dataHashMap))))

    
(unless (fboundp 'jm_getKey_0) (cl-defgeneric jm_getKey_0 (this)))
(cl-defmethod jm_getKey_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getName_0 this)))))

    
(unless (fboundp 'jm_getContextConfigurationInterface_0) (cl-defgeneric jm_getContextConfigurationInterface_0 (this)))
(cl-defmethod jm_getContextConfigurationInterface_0 ((this StoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_contextConfigurationInterface)))))

    
(unless (fboundp 'jm_setContextConfigurationInterface_1) (cl-defgeneric jm_setContextConfigurationInterface_1 (this p1)))
(cl-defmethod jm_setContextConfigurationInterface_1 ((this StoreFront) l_contextConfigurationInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_contextConfigurationInterface) l_contextConfigurationInterface))))
(JR.inheritStatics "StoreFront" "StoreFrontInterface")


(JR.classPackage "StoreFront" "org.allbinary.business.context.modules.storefront")

