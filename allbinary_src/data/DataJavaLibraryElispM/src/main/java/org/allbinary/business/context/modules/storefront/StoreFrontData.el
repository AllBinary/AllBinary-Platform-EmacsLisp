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

(defclass StoreFrontData (JObject)
  ((f_CANCEL :initform nil)
   (f_SELECT :initform nil)
   (f_INSTALL :initform nil)
   (f_INSTALL_COMPLETE :initform nil)
   (f_NAME :initform nil)
   (f_CURRENTHOSTNAME :initform nil)
   (f_CURRENTHOSTNAMEPATH :initform nil)
   (f_CURRENTHOMEHOSTNAME :initform nil)
   (f_CURRENTHOMEHOSTNAMEPATH :initform nil)
   (f_HOMEHOSTNAME :initform nil)
   (f_HOMEHOSTNAMEPATH :initform nil)
   (f_HOSTNAME :initform nil)
   (f_HOSTNAMEPATH :initform nil)
   (f_TESTHOMEHOSTNAME :initform nil)
   (f_TESTHOMEHOSTNAMEPATH :initform nil)
   (f_TESTHOSTNAME :initform nil)
   (f_TESTHOSTNAMEPATH :initform nil)
   (f_IMAGEPATH :initform nil)
   (f_STATICPATH :initform nil)
   (f_CATEGORYPATH :initform nil)
   (f_INVENTORYCONTROL :initform nil)
   (f_CONFIGURATION :initform nil)
   (f_SUBSTORES :initform nil)
   (f_TAGLOCATION :initform nil)
   (f_PACKAGELOCATION :initform nil)
   (f_FTP :initform nil)
   (f_FTPPATH :initform nil)
   (f_FTPUSERNAME :initform nil)
   (f_FTPPASSWORD :initform nil)
   (f_TESTFTP :initform nil)
   (f_TESTFTPPATH :initform nil)
   (f_TESTFTPUSERNAME :initform nil)
   (f_TESTFTPPASSWORD :initform nil)
   (f_SELECTSTORENAME :initform nil)))

(defvar StoreFrontData.jcell_instance :jnone)
(defun StoreFrontData.jstatic_instance ()
  (when (eq StoreFrontData.jcell_instance :jnone) (setq StoreFrontData.jcell_instance nil) (setq StoreFrontData.jcell_instance (StoreFrontData.jnew_0)))
  StoreFrontData.jcell_instance)
(defun StoreFrontData.jset_instance (value) (setq StoreFrontData.jcell_instance value))
(gv-define-simple-setter StoreFrontData.jstatic_instance StoreFrontData.jset_instance)

(defun StoreFrontData.jnew_0 ()
  (let ((this (make-instance 'StoreFrontData)))
    (StoreFrontData.jinit_0 this)
    this))

(defun StoreFrontData.jinit_0 (this)
    (setf (slot-value this 'f_CANCEL) "Cancel Store Front")
    (setf (slot-value this 'f_SELECT) "Select Store Front")
    (setf (slot-value this 'f_INSTALL) "Install Store Front")
    (setf (slot-value this 'f_INSTALL_COMPLETE) "Install Store Front Complete")
    (setf (slot-value this 'f_NAME) "STOREFRONT_NAME")
    (setf (slot-value this 'f_CURRENTHOSTNAME) "STOREFRONT_CURRENTHOSTNAME")
    (setf (slot-value this 'f_CURRENTHOSTNAMEPATH) "STOREFRONT_CURRENTHOSTNAMEPATH")
    (setf (slot-value this 'f_CURRENTHOMEHOSTNAME) "STOREFRONT_CURRENTHOMEHOSTNAME")
    (setf (slot-value this 'f_CURRENTHOMEHOSTNAMEPATH) "STOREFRONT_CURRENTHOMEHOSTNAMEPATH")
    (setf (slot-value this 'f_HOMEHOSTNAME) "STOREFRONT_HOMEHOSTNAME")
    (setf (slot-value this 'f_HOMEHOSTNAMEPATH) "STOREFRONT_HOMEHOSTNAMEPATH")
    (setf (slot-value this 'f_HOSTNAME) "STOREFRONT_HOSTNAME")
    (setf (slot-value this 'f_HOSTNAMEPATH) "STOREFRONT_HOSTNAMEPATH")
    (setf (slot-value this 'f_TESTHOMEHOSTNAME) "STOREFRONT_TESTHOMEHOSTNAME")
    (setf (slot-value this 'f_TESTHOMEHOSTNAMEPATH) "STOREFRONT_TESTHOMEHOSTNAMEPATH")
    (setf (slot-value this 'f_TESTHOSTNAME) "STOREFRONT_TESTHOSTNAME")
    (setf (slot-value this 'f_TESTHOSTNAMEPATH) "STOREFRONT_TESTHOSTNAMEPATH")
    (setf (slot-value this 'f_IMAGEPATH) "STOREFRONT_IMAGEPATH")
    (setf (slot-value this 'f_STATICPATH) "STOREFRONT_STATICPATH")
    (setf (slot-value this 'f_CATEGORYPATH) "STOREFRONT_CATEGORYPATH")
    (setf (slot-value this 'f_INVENTORYCONTROL) "STOREFRONT_INVENTORYCONTROL")
    (setf (slot-value this 'f_CONFIGURATION) "STOREFRONT_CONFIGURATION")
    (setf (slot-value this 'f_SUBSTORES) "STOREFRONT_SUBSTORES")
    (setf (slot-value this 'f_TAGLOCATION) "STOREFRONT_TAGLOCATION")
    (setf (slot-value this 'f_PACKAGELOCATION) "STOREFRONT_PACKAGELOCATION")
    (setf (slot-value this 'f_FTP) "STOREFRONT_FTP")
    (setf (slot-value this 'f_FTPPATH) "STOREFRONT_FTPPATH")
    (setf (slot-value this 'f_FTPUSERNAME) "STOREFRONT_FTPUSERNAME")
    (setf (slot-value this 'f_FTPPASSWORD) "STOREFRONT_FTPPASSWORD")
    (setf (slot-value this 'f_TESTFTP) "STOREFRONT_TESTFTP")
    (setf (slot-value this 'f_TESTFTPPATH) "STOREFRONT_TESTFTPPATH")
    (setf (slot-value this 'f_TESTFTPUSERNAME) "STOREFRONT_TESTFTPUSERNAME")
    (setf (slot-value this 'f_TESTFTPPASSWORD) "STOREFRONT_TESTFTPPASSWORD")
    (setf (slot-value this 'f_SELECTSTORENAME) "STOREFRONT_SELECTSTORENAME")
  this)

    
(defun StoreFrontData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StoreFrontData.jstatic_instance)))))


(JR.classPackage "StoreFrontData" "org.allbinary.business.context.modules.storefront")

