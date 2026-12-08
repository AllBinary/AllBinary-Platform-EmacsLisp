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
;;;; package org.allbinary.game.combat.destroy

(defclass DestroyableBaseBehavior (JObject)
  ())

(JR.registerInterfaces (quote DestroyableBaseBehavior) (quote (DestroyableInterface )))

(defvar DestroyableBaseBehavior.jcell_instance :jnone)
(defun DestroyableBaseBehavior.jstatic_instance ()
  (when (eq DestroyableBaseBehavior.jcell_instance :jnone) (setq DestroyableBaseBehavior.jcell_instance nil) (setq DestroyableBaseBehavior.jcell_instance (DestroyableBaseBehavior.jnew_0)))
  DestroyableBaseBehavior.jcell_instance)
(defun DestroyableBaseBehavior.jset_instance (value) (setq DestroyableBaseBehavior.jcell_instance value))
(gv-define-simple-setter DestroyableBaseBehavior.jstatic_instance DestroyableBaseBehavior.jset_instance)

(defun DestroyableBaseBehavior.jnew_0 ()
  (let ((this (make-instance 'DestroyableBaseBehavior)))
    (DestroyableBaseBehavior.jinit_0 this)
    this))

(defun DestroyableBaseBehavior.jinit_0 (this)
  this)

    
(defun DestroyableBaseBehavior.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DestroyableBaseBehavior.jstatic_instance)))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this DestroyableBaseBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.className this)))))

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this DestroyableBaseBehavior))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this DestroyableBaseBehavior) l_destroyed)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "DestroyableBaseBehavior" "DestroyableInterface")


(JR.classPackage "DestroyableBaseBehavior" "org.allbinary.game.combat.destroy")

