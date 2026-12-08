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

(defclass DestroyableSimpleBehavior (DestroyableBaseBehavior)
  ((f_ownerLayer :initform nil)
   (f_destroyed :initform nil)))

    
(defun DestroyableSimpleBehavior.jnew_1 (l_ownerLayer)
  (let ((this (make-instance 'DestroyableSimpleBehavior)))
    (DestroyableSimpleBehavior.jinit_1 this l_ownerLayer)
    this))

(defun DestroyableSimpleBehavior.jinit_1 (this l_ownerLayer)
  (JR.superInit "DestroyableBaseBehavior" 0 this)
    
    (setf (slot-value this 'f_destroyed) nil)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_ownerLayer) l_ownerLayer)))
  this)

    
(unless (fboundp 'jm_isDestroyed_0) (cl-defgeneric jm_isDestroyed_0 (this)))
(cl-defmethod jm_isDestroyed_0 ((this DestroyableSimpleBehavior))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_destroyed)))))

    
(unless (fboundp 'jm_setDestroyed_1) (cl-defgeneric jm_setDestroyed_1 (this p1)))
(cl-defmethod jm_setDestroyed_1 ((this DestroyableSimpleBehavior) l_destroyed)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_destroyed) l_destroyed)
        (if (jm_isDestroyed_0 this)
            (progn
            (jm_add_1 (DestroyedLayerProcessor.jm_getInstance_0) (JR.lexicalField this 'f_ownerLayer)))))))
(JR.inheritStatics "DestroyableSimpleBehavior" "DestroyableBaseBehavior")


(JR.classPackage "DestroyableSimpleBehavior" "org.allbinary.game.combat.destroy")

