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

(defclass PreGameLockablePaintable (LockablePaintable)
  ((f_halfWidth :initform 0)
   (f_paintableForm :initform nil)))

    
(defun PreGameLockablePaintable.jnew_2 (l_paintableForm l_lockedIndex)
  (let ((this (make-instance 'PreGameLockablePaintable)))
    (PreGameLockablePaintable.jinit_2 this l_paintableForm l_lockedIndex)
    this))

(defun PreGameLockablePaintable.jinit_2 (this l_paintableForm l_lockedIndex)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LockablePaintable" 1 this l_lockedIndex)
    
     nil)
        (setf (JR.lexicalField this 'f_paintableForm) l_paintableForm)
        (setf (JR.lexicalField this 'f_halfWidth) (JR.idiv (jm_getWidth_0 (jm_getWithKey_1 (GameFeatureImageCacheFactory.jm_getInstance_0) (slot-value (LockedResources.jm_getInstance_0) 'f_LOCKED_DEMO_GAME_FEATURE_RESOURCE))) 2))))
  this)

    
(unless (fboundp 'jm_paint_4) (cl-defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paint_4 ((this PreGameLockablePaintable) l_graphics l_currentIndex l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (and (jm_isLocked_0 (LockedUtil.jm_getInstance_0)) (>= (jm_getSelectedIndex_0 (jm_getPaintableForm_0 this)) (jm_getLockedIndex_0 this)))
            (progn
            (jm_paintXY_3 (jm_getAnimation_0 this) l_graphics (JR.i32 (- (jm_getDx_0 (jm_getPaintableForm_0 this)) (JR.lexicalField this 'f_halfWidth))) (JR.i32 (+ (jm_getDy_0 (jm_getPaintableForm_0 this)) 34)))))))))

    
(unless (fboundp 'jm_getPaintableForm_0) (cl-defgeneric jm_getPaintableForm_0 (this)))
(cl-defmethod jm_getPaintableForm_0 ((this PreGameLockablePaintable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paintableForm)))))
(JR.inheritStatics "PreGameLockablePaintable" "LockablePaintable")


(JR.classPackage "PreGameLockablePaintable" "org.allbinary.game.displayable.canvas")

