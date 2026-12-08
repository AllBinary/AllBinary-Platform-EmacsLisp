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
;;;; package org.allbinary.game.combat.destroy.event

(defclass DestroyEventFactory (JObject)
  ((f_combatGameCanvas :initform nil)))

(JR.registerInterfaces (quote DestroyEventFactory) (quote (AllBinaryEventObjectFactoryInterface )))

    
(defun DestroyEventFactory.jnew_1 (l_combatGameCanvas)
  (let ((this (make-instance 'DestroyEventFactory)))
    (DestroyEventFactory.jinit_1 this l_combatGameCanvas)
    this))

(defun DestroyEventFactory.jinit_1 (this l_combatGameCanvas)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_combatGameCanvas) l_combatGameCanvas)))
  this)

    
(unless (fboundp 'jm_getInstance_0) (cl-defgeneric jm_getInstance_0 (this)))
(cl-defmethod jm_getInstance_0 ((this DestroyEventFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DestroyedEvent.jnew_1 (JR.lexicalField this 'f_combatGameCanvas))))))
(JR.inheritStatics "DestroyEventFactory" "AllBinaryEventObjectFactoryInterface")


(JR.classPackage "DestroyEventFactory" "org.allbinary.game.combat.destroy.event")

