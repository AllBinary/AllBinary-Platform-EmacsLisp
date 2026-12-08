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
;;;; package org.allbinary.graphics.form

(defclass LockablePaintable (ItemPaintable)
  ((f_animation :initform nil)
   (f_lockedIndex :initform 0)))

    
(defun LockablePaintable.jnew_1 (l_lockedIndex)
  (let ((this (make-instance 'LockablePaintable)))
    (LockablePaintable.jinit_1 this l_lockedIndex)
    this))

(defun LockablePaintable.jinit_1 (this l_lockedIndex)
  (JR.superInit "ItemPaintable" 0 this)
    (setf (slot-value this 'f_animation) (jm_getInstance_1 (jm_get_1 (FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0) (slot-value (LockedResources.jm_getInstance_0) 'f_LOCKED_DEMO_GAME_FEATURE_RESOURCE)) 0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_lockedIndex) l_lockedIndex)))
  this)

    
(unless (fboundp 'jm_paint_4) (cl-defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paint_4 ((this LockablePaintable) l_graphics l_currentIndex l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (and (jm_isLocked_0 (LockedUtil.jm_getInstance_0)) (>= l_currentIndex (jm_getLockedIndex_0 this)))
            (progn
            (jm_paintXY_3 (jm_getAnimation_0 this) l_graphics l_x l_y)))))))

    
(unless (fboundp 'jm_getLockedIndex_0) (cl-defgeneric jm_getLockedIndex_0 (this)))
(cl-defmethod jm_getLockedIndex_0 ((this LockablePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_lockedIndex)))))

    
(unless (fboundp 'jm_getAnimation_0) (cl-defgeneric jm_getAnimation_0 (this)))
(cl-defmethod jm_getAnimation_0 ((this LockablePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animation)))))
(JR.inheritStatics "LockablePaintable" "ItemPaintable")


(JR.classPackage "LockablePaintable" "org.allbinary.graphics.form")

