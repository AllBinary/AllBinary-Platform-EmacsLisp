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
;;;; package org.allbinary.data.tables.user.quoterequest

(defclass QuoteRequestEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar QuoteRequestEntityFactory.jcell_instance :jnone)
(defun QuoteRequestEntityFactory.jstatic_instance ()
  (when (eq QuoteRequestEntityFactory.jcell_instance :jnone) (setq QuoteRequestEntityFactory.jcell_instance nil) (setq QuoteRequestEntityFactory.jcell_instance (QuoteRequestEntityFactory.jnew_0)))
  QuoteRequestEntityFactory.jcell_instance)
(defun QuoteRequestEntityFactory.jset_instance (value) (setq QuoteRequestEntityFactory.jcell_instance value))
(gv-define-simple-setter QuoteRequestEntityFactory.jstatic_instance QuoteRequestEntityFactory.jset_instance)

    
(defun QuoteRequestEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (QuoteRequestEntityFactory.jstatic_instance)))))

    
(defun QuoteRequestEntityFactory.jnew_0 ()
  (let ((this (make-instance 'QuoteRequestEntityFactory)))
    (QuoteRequestEntityFactory.jinit_0 this)
    this))

(defun QuoteRequestEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getQuoteRequestEntityInstance_0) (cl-defgeneric jm_getQuoteRequestEntityInstance_0 (this)))
(cl-defmethod jm_getQuoteRequestEntityInstance_0 ((this QuoteRequestEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (QuoteRequestEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "QuoteRequestEntityFactory" "org.allbinary.data.tables.user.quoterequest")

