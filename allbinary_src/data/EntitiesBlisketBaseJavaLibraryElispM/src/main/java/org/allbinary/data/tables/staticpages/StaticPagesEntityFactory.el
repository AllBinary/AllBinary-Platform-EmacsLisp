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
;;;; package org.allbinary.data.tables.staticpages

(defclass StaticPagesEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar StaticPagesEntityFactory.jcell_instance :jnone)
(defun StaticPagesEntityFactory.jstatic_instance ()
  (when (eq StaticPagesEntityFactory.jcell_instance :jnone) (setq StaticPagesEntityFactory.jcell_instance nil) (setq StaticPagesEntityFactory.jcell_instance (StaticPagesEntityFactory.jnew_0)))
  StaticPagesEntityFactory.jcell_instance)
(defun StaticPagesEntityFactory.jset_instance (value) (setq StaticPagesEntityFactory.jcell_instance value))
(gv-define-simple-setter StaticPagesEntityFactory.jstatic_instance StaticPagesEntityFactory.jset_instance)

    
(defun StaticPagesEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StaticPagesEntityFactory.jstatic_instance)))))

    
(defun StaticPagesEntityFactory.jnew_0 ()
  (let ((this (make-instance 'StaticPagesEntityFactory)))
    (StaticPagesEntityFactory.jinit_0 this)
    this))

(defun StaticPagesEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getStaticPagesEntityInstance_0) (cl-defgeneric jm_getStaticPagesEntityInstance_0 (this)))
(cl-defmethod jm_getStaticPagesEntityInstance_0 ((this StaticPagesEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (StaticPagesEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "StaticPagesEntityFactory" "org.allbinary.data.tables.staticpages")

