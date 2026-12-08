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
;;;; package org.allbinary.business.context.modules.storefronts

(defclass BasicStoreFront (JObject)
  ((f_name :initform nil)
   (f_userName :initform nil)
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
   (f_lastModified :initform nil)))

(JR.registerInterfaces (quote BasicStoreFront) (quote (BasicStoreFrontInterface )))

    
(defun BasicStoreFront.jnew_0 ()
  (let ((this (make-instance 'BasicStoreFront)))
    (BasicStoreFront.jinit_0 this)
    this))

(defun BasicStoreFront.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun BasicStoreFront.jnew_1 (l_storeHashMap)
  (let ((this (make-instance 'BasicStoreFront)))
    (BasicStoreFront.jinit_1 this l_storeHashMap)
    this))

(defun BasicStoreFront.jinit_1 (this l_storeHashMap)
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_storeFrontData)
    (cl-block jreturn
        (setf l_storeFrontData (StoreFrontData.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_name) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_NAME)))
        (setf (JR.lexicalField this 'f_userName) (jm_get_1 l_storeHashMap (UserData.jstatic_USERNAME)))
        (setf (JR.lexicalField this 'f_basketName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_NAME)))
        (setf (JR.lexicalField this 'f_homeHostName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_HOMEHOSTNAME)))
        (setf (JR.lexicalField this 'f_homeHostNamePath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_HOMEHOSTNAMEPATH)))
        (setf (JR.lexicalField this 'f_hostName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_HOSTNAME)))
        (setf (JR.lexicalField this 'f_hostNamePath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_HOSTNAMEPATH)))
        (setf (JR.lexicalField this 'f_testHomeHostName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTHOMEHOSTNAME)))
        (setf (JR.lexicalField this 'f_testHomeHostNamePath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTHOMEHOSTNAMEPATH)))
        (setf (JR.lexicalField this 'f_testHostName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTHOSTNAME)))
        (setf (JR.lexicalField this 'f_testHostNamePath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTHOSTNAMEPATH)))
        (setf (JR.lexicalField this 'f_imagePath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_IMAGEPATH)))
        (setf (JR.lexicalField this 'f_staticPath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_STATICPATH)))
        (setf (JR.lexicalField this 'f_categoryPath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_CATEGORYPATH)))
        (setf (JR.lexicalField this 'f_inventoryControl) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_INVENTORYCONTROL)))
        (setf (JR.lexicalField this 'f_subStores) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_SUBSTORES)))
        (setf (JR.lexicalField this 'f_tagLocation) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TAGLOCATION)))
        (setf (JR.lexicalField this 'f_packageLocation) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_PACKAGELOCATION)))
        (setf (JR.lexicalField this 'f_ftp) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_FTP)))
        (setf (JR.lexicalField this 'f_ftpPath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_FTPPATH)))
        (setf (JR.lexicalField this 'f_ftpUserName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_FTPUSERNAME)))
        (setf (JR.lexicalField this 'f_ftpPassword) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_FTPPASSWORD)))
        (setf (JR.lexicalField this 'f_testFtp) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTFTP)))
        (setf (JR.lexicalField this 'f_testFtpPath) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTFTPPATH)))
        (setf (JR.lexicalField this 'f_testFtpUserName) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTFTPUSERNAME)))
        (setf (JR.lexicalField this 'f_testFtpPassword) (jm_get_1 l_storeHashMap (slot-value l_storeFrontData 'f_TESTFTPPASSWORD)))
        (setf (JR.lexicalField this 'f_timeCreated) (jm_get_1 l_storeHashMap (slot-value (EntryData.jm_getInstance_0) 'f_TIMECREATED)))
        (setf (JR.lexicalField this 'f_lastModified) (jm_get_1 l_storeHashMap (slot-value (EntryData.jm_getInstance_0) 'f_LASTMODIFIED)))))
  this)

    
(unless (fboundp 'jm_getTestHtmlPath_0) (cl-defgeneric jm_getTestHtmlPath_0 (this)))
(cl-defmethod jm_getTestHtmlPath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (+ (URLGLOBALS.jm_getTestHtmlPath_0) (jm_getCurrentHostNamePath_0 this)))))))

    
(unless (fboundp 'jm_getCurrentHostName_0) (cl-defgeneric jm_getCurrentHostName_0 (this)))
(cl-defmethod jm_getCurrentHostName_0 ((this BasicStoreFront))
  (let (l_location)
    (cl-block jreturn
        (setf l_location nil)
        (if (URLGLOBALS.jm_isTestingMode_0)
            (progn
            (setf l_location (jm_getTestHostName_0 this)))
            (progn
            (setf l_location (jm_getHostName_0 this))))
        (cl-return-from jreturn l_location))))

    
(unless (fboundp 'jm_getCurrentHostNamePath_0) (cl-defgeneric jm_getCurrentHostNamePath_0 (this)))
(cl-defmethod jm_getCurrentHostNamePath_0 ((this BasicStoreFront))
  (let (l_location)
    (cl-block jreturn
        (setf l_location nil)
        (if (URLGLOBALS.jm_isTestingMode_0)
            (progn
            (setf l_location (jm_getTestHostNamePath_0 this)))
            (progn
            (setf l_location (jm_getHostNamePath_0 this))))
        (cl-return-from jreturn l_location))))

    
(unless (fboundp 'jm_getCurrentHomeHostName_0) (cl-defgeneric jm_getCurrentHomeHostName_0 (this)))
(cl-defmethod jm_getCurrentHomeHostName_0 ((this BasicStoreFront))
  (let (l_location)
    (cl-block jreturn
        (setf l_location nil)
        (if (URLGLOBALS.jm_isTestingMode_0)
            (progn
            (setf l_location (jm_getTestHomeHostName_0 this)))
            (progn
            (setf l_location (jm_getHomeHostName_0 this))))
        (cl-return-from jreturn l_location))))

    
(unless (fboundp 'jm_getCurrentHomeHostNamePath_0) (cl-defgeneric jm_getCurrentHomeHostNamePath_0 (this)))
(cl-defmethod jm_getCurrentHomeHostNamePath_0 ((this BasicStoreFront))
  (let (l_location)
    (cl-block jreturn
        (setf l_location nil)
        (if (URLGLOBALS.jm_isTestingMode_0)
            (progn
            (setf l_location (jm_getTestHomeHostNamePath_0 this)))
            (progn
            (setf l_location (jm_getHomeHostNamePath_0 this))))
        (cl-return-from jreturn l_location))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_getUserName_0) (cl-defgeneric jm_getUserName_0 (this)))
(cl-defmethod jm_getUserName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_userName)))))

    
(unless (fboundp 'jm_getBasketName_0) (cl-defgeneric jm_getBasketName_0 (this)))
(cl-defmethod jm_getBasketName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basketName)))))

    
(unless (fboundp 'jm_getHomeHostName_0) (cl-defgeneric jm_getHomeHostName_0 (this)))
(cl-defmethod jm_getHomeHostName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_homeHostName)))))

    
(unless (fboundp 'jm_getHomeHostNamePath_0) (cl-defgeneric jm_getHomeHostNamePath_0 (this)))
(cl-defmethod jm_getHomeHostNamePath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_homeHostNamePath)))))

    
(unless (fboundp 'jm_getHostName_0) (cl-defgeneric jm_getHostName_0 (this)))
(cl-defmethod jm_getHostName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hostName)))))

    
(unless (fboundp 'jm_getHostNamePath_0) (cl-defgeneric jm_getHostNamePath_0 (this)))
(cl-defmethod jm_getHostNamePath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hostNamePath)))))

    
(unless (fboundp 'jm_getTestHomeHostName_0) (cl-defgeneric jm_getTestHomeHostName_0 (this)))
(cl-defmethod jm_getTestHomeHostName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testHomeHostName)))))

    
(unless (fboundp 'jm_getTestHomeHostNamePath_0) (cl-defgeneric jm_getTestHomeHostNamePath_0 (this)))
(cl-defmethod jm_getTestHomeHostNamePath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testHomeHostNamePath)))))

    
(unless (fboundp 'jm_getTestHostName_0) (cl-defgeneric jm_getTestHostName_0 (this)))
(cl-defmethod jm_getTestHostName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testHostName)))))

    
(unless (fboundp 'jm_getTestHostNamePath_0) (cl-defgeneric jm_getTestHostNamePath_0 (this)))
(cl-defmethod jm_getTestHostNamePath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testHostNamePath)))))

    
(unless (fboundp 'jm_getStaticPath_0) (cl-defgeneric jm_getStaticPath_0 (this)))
(cl-defmethod jm_getStaticPath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_staticPath)))))

    
(unless (fboundp 'jm_getCategoryPath_0) (cl-defgeneric jm_getCategoryPath_0 (this)))
(cl-defmethod jm_getCategoryPath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_categoryPath)))))

    
(unless (fboundp 'jm_getInventoryControl_0) (cl-defgeneric jm_getInventoryControl_0 (this)))
(cl-defmethod jm_getInventoryControl_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inventoryControl)))))

    
(unless (fboundp 'jm_getSubStores_0) (cl-defgeneric jm_getSubStores_0 (this)))
(cl-defmethod jm_getSubStores_0 ((this BasicStoreFront))
  (let (l_tokenizer l_subStoreVector)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_tokenizer (Tokenizer.jnew_1 (slot-value (CommonSeps.jm_getInstance_0) 'f_SEMICOLON)))
            (setf l_subStoreVector (jm_getTokensFromString_2 l_tokenizer (JR.lexicalField this 'f_subStores) (BasicArrayListD.jnew_0)))
            (cl-return-from jreturn l_subStoreVector)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTagLocation_0) (cl-defgeneric jm_getTagLocation_0 (this)))
(cl-defmethod jm_getTagLocation_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_tagLocation)))))

    
(unless (fboundp 'jm_getPackageLocation_0) (cl-defgeneric jm_getPackageLocation_0 (this)))
(cl-defmethod jm_getPackageLocation_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_packageLocation)))))

    
(unless (fboundp 'jm_getFtp_0) (cl-defgeneric jm_getFtp_0 (this)))
(cl-defmethod jm_getFtp_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftp)))))

    
(unless (fboundp 'jm_getFtpUserName_0) (cl-defgeneric jm_getFtpUserName_0 (this)))
(cl-defmethod jm_getFtpUserName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpUserName)))))

    
(unless (fboundp 'jm_getFtpPassword_0) (cl-defgeneric jm_getFtpPassword_0 (this)))
(cl-defmethod jm_getFtpPassword_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpPassword)))))

    
(unless (fboundp 'jm_getTestFtp_0) (cl-defgeneric jm_getTestFtp_0 (this)))
(cl-defmethod jm_getTestFtp_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testFtp)))))

    
(unless (fboundp 'jm_getTestFtpUserName_0) (cl-defgeneric jm_getTestFtpUserName_0 (this)))
(cl-defmethod jm_getTestFtpUserName_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testFtpUserName)))))

    
(unless (fboundp 'jm_getTestFtpPassword_0) (cl-defgeneric jm_getTestFtpPassword_0 (this)))
(cl-defmethod jm_getTestFtpPassword_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testFtpPassword)))))

    
(unless (fboundp 'jm_getFtpPath_0) (cl-defgeneric jm_getFtpPath_0 (this)))
(cl-defmethod jm_getFtpPath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_ftpPath)))))

    
(unless (fboundp 'jm_getTestFtpPath_0) (cl-defgeneric jm_getTestFtpPath_0 (this)))
(cl-defmethod jm_getTestFtpPath_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_testFtpPath)))))

    
(unless (fboundp 'jm_getTimeCreated_0) (cl-defgeneric jm_getTimeCreated_0 (this)))
(cl-defmethod jm_getTimeCreated_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_timeCreated)))))

    
(unless (fboundp 'jm_getLastModified_0) (cl-defgeneric jm_getLastModified_0 (this)))
(cl-defmethod jm_getLastModified_0 ((this BasicStoreFront))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lastModified)))))
(JR.inheritStatics "BasicStoreFront" "BasicStoreFrontInterface")


(JR.classPackage "BasicStoreFront" "org.allbinary.business.context.modules.storefronts")

