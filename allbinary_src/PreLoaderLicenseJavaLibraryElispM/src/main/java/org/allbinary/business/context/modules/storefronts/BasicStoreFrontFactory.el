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

(defclass BasicStoreFrontFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar BasicStoreFrontFactory.jcell_instance :jnone)
(defun BasicStoreFrontFactory.jstatic_instance ()
  (when (eq BasicStoreFrontFactory.jcell_instance :jnone) (setq BasicStoreFrontFactory.jcell_instance nil) (setq BasicStoreFrontFactory.jcell_instance (BasicStoreFrontFactory.jnew_0)))
  BasicStoreFrontFactory.jcell_instance)
(defun BasicStoreFrontFactory.jset_instance (value) (setq BasicStoreFrontFactory.jcell_instance value))
(gv-define-simple-setter BasicStoreFrontFactory.jstatic_instance BasicStoreFrontFactory.jset_instance)

    
(defun BasicStoreFrontFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BasicStoreFrontFactory.jstatic_instance)))))

    
(defun BasicStoreFrontFactory.jnew_0 ()
  (let ((this (make-instance 'BasicStoreFrontFactory)))
    (BasicStoreFrontFactory.jinit_0 this)
    this))

(defun BasicStoreFrontFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this BasicStoreFrontFactory) l_storeName)
  (let (l_storeFronts l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_storeFronts (BasicStoreFrontsEntity.jnew_0))
            (cl-return-from jreturn (jm_getStoreFrontInterface_1 l_storeFronts l_storeName))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_FACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "BasicStoreFrontFactory" "org.allbinary.business.context.modules.storefronts")

