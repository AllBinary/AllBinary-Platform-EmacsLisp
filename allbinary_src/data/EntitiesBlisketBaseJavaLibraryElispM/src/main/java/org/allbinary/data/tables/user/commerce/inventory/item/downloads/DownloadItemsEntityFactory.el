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
;;;; package org.allbinary.data.tables.user.commerce.inventory.item.downloads

(defclass DownloadItemsEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar DownloadItemsEntityFactory.jcell_instance :jnone)
(defun DownloadItemsEntityFactory.jstatic_instance ()
  (when (eq DownloadItemsEntityFactory.jcell_instance :jnone) (setq DownloadItemsEntityFactory.jcell_instance nil) (setq DownloadItemsEntityFactory.jcell_instance (DownloadItemsEntityFactory.jnew_0)))
  DownloadItemsEntityFactory.jcell_instance)
(defun DownloadItemsEntityFactory.jset_instance (value) (setq DownloadItemsEntityFactory.jcell_instance value))
(gv-define-simple-setter DownloadItemsEntityFactory.jstatic_instance DownloadItemsEntityFactory.jset_instance)

    
(defun DownloadItemsEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DownloadItemsEntityFactory.jstatic_instance)))))

    
(defun DownloadItemsEntityFactory.jnew_0 ()
  (let ((this (make-instance 'DownloadItemsEntityFactory)))
    (DownloadItemsEntityFactory.jinit_0 this)
    this))

(defun DownloadItemsEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getDownloadItemsEntityInstance_0) (cl-defgeneric jm_getDownloadItemsEntityInstance_0 (this)))
(cl-defmethod jm_getDownloadItemsEntityInstance_0 ((this DownloadItemsEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (DownloadItemsEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "DownloadItemsEntityFactory" "org.allbinary.data.tables.user.commerce.inventory.item.downloads")

