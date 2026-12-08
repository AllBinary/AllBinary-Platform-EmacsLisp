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
;;;; package org.allbinary.data.tables.user.commerce.inventory.item.special

(defclass SpecialItemsEntityFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar SpecialItemsEntityFactory.jcell_instance :jnone)
(defun SpecialItemsEntityFactory.jstatic_instance ()
  (when (eq SpecialItemsEntityFactory.jcell_instance :jnone) (setq SpecialItemsEntityFactory.jcell_instance nil) (setq SpecialItemsEntityFactory.jcell_instance (SpecialItemsEntityFactory.jnew_0)))
  SpecialItemsEntityFactory.jcell_instance)
(defun SpecialItemsEntityFactory.jset_instance (value) (setq SpecialItemsEntityFactory.jcell_instance value))
(gv-define-simple-setter SpecialItemsEntityFactory.jstatic_instance SpecialItemsEntityFactory.jset_instance)

    
(defun SpecialItemsEntityFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SpecialItemsEntityFactory.jstatic_instance)))))

    
(defun SpecialItemsEntityFactory.jnew_0 ()
  (let ((this (make-instance 'SpecialItemsEntityFactory)))
    (SpecialItemsEntityFactory.jinit_0 this)
    this))

(defun SpecialItemsEntityFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getSpecialItemsEntityInstance_0) (cl-defgeneric jm_getSpecialItemsEntityInstance_0 (this)))
(cl-defmethod jm_getSpecialItemsEntityInstance_0 ((this SpecialItemsEntityFactory))
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (SpecialItemsEntity.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_ENTITYFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "SpecialItemsEntityFactory" "org.allbinary.data.tables.user.commerce.inventory.item.special")

