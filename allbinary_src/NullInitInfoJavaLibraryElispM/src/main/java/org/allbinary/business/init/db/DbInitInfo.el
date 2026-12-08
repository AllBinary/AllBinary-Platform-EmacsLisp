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
;;;; package org.allbinary.business.init.db

;import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
(defclass DbInitInfo (DbConnectionInfo)
  ())

    
(defun DbInitInfo.jnew_2 (l_initFileName l_read)
  (let ((this (make-instance 'DbInitInfo)))
    (DbInitInfo.jinit_2 this l_initFileName l_read)
    this))

(defun DbInitInfo.jinit_2 (this l_initFileName l_read)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "DbConnectionInfo" 0 this) nil)))
  this)

    
(unless (fboundp 'jm_getUrl_0) (cl-defgeneric jm_getUrl_0 (this)))
(cl-defmethod jm_getUrl_0 ((this DbInitInfo))
  (let (l_url)
    (cl-block jreturn
        (setf l_url (JR.superCall (quote DbConnectionInfo) (function jm_getUrl_0) this))
        (PreLogUtil.jm_put_3 (JR.concat "Url: " l_url) this "getUrl")
        (cl-return-from jreturn l_url))))

    
(unless (fboundp 'jm_write_0) (cl-defgeneric jm_write_0 (this)))
(cl-defmethod jm_write_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_load_0) (cl-defgeneric jm_load_0 (this)))
(cl-defmethod jm_load_0 ((this DbInitInfo))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setHasRead_1) (cl-defgeneric jm_setHasRead_1 (this p1)))
(cl-defmethod jm_setHasRead_1 ((this DbInitInfo) l_value)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "DbInitInfo" "DbConnectionInfo")


(JR.classPackage "DbInitInfo" "org.allbinary.business.init.db")

