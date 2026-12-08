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
;;;; package org.allbinary.game.displayable.canvas

(defclass PreGameLockableFormPaintableFactory (ItemPaintableFactory)
  ((f_lockedIndex :initform 0)))

    
(defun PreGameLockableFormPaintableFactory.jnew_1 (l_lockedIndex)
  (let ((this (make-instance 'PreGameLockableFormPaintableFactory)))
    (PreGameLockableFormPaintableFactory.jinit_1 this l_lockedIndex)
    this))

(defun PreGameLockableFormPaintableFactory.jinit_1 (this l_lockedIndex)
  (JR.superInit "ItemPaintableFactory" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lockedIndex) l_lockedIndex)))
  this)

    
(unless (fboundp 'jm_getInstanceItemPaintable_1) (cl-defgeneric jm_getInstanceItemPaintable_1 (this p1)))
(cl-defmethod jm_getInstanceItemPaintable_1 ((this PreGameLockableFormPaintableFactory) l_paintableForm)
  (if (or (and l_paintableForm (with-no-warnings (cl-next-method-p)) (cl-find-class 'PaintableForm) (not (JR.instanceOf l_paintableForm 'PaintableForm)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PreGameLockablePaintable.jnew_2 l_paintableForm (JR.lexicalField this 'f_lockedIndex)))))))
(JR.inheritStatics "PreGameLockableFormPaintableFactory" "ItemPaintableFactory")


(JR.classPackage "PreGameLockableFormPaintableFactory" "org.allbinary.game.displayable.canvas")

