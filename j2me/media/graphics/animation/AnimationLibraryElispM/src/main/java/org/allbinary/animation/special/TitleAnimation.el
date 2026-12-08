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
;;;; package org.allbinary.animation.special

(defclass TitleAnimation (SpecialAnimation)
  ((f_systemWrapper :initform nil)
   (f_deltaX :initform 0.0)
   (f_deltaY :initform 0.0)
   (f_deltaZ :initform 0.0)
   (f_basicColorArray :initform nil)
   (f_dxArray :initform nil)
   (f_dyArray :initform nil)
   (f_widthP :initform 0)
   (f_animationInterfaceArray :initform nil)
   (f_sizeP :initform 0)
   (f_y :initform 0)
   (f_lastFrameStartTime :initform 0)
   (f_displayInfoSingleton :initform nil)
   (f_CLEAR_COLOR :initform nil)))

    
(defun TitleAnimation.jm_createAnimation_6 (l_animationInterfaceArray l_basicColorArray l_dxArray l_dyArray l_y l_width)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TitleAnimation.jnew_7 l_animationInterfaceArray l_basicColorArray l_dxArray l_dyArray l_y l_width (IndexedAnimationBehavior.jnew_2 1 250))))))

    
(defun TitleAnimation.jnew_7 (l_animationInterfaceArray l_basicColorArray l_dxArray l_dyArray l_y l_width l_animationBehavior)
  (let ((this (make-instance 'TitleAnimation)))
    (TitleAnimation.jinit_7 this l_animationInterfaceArray l_basicColorArray l_dxArray l_dyArray l_y l_width l_animationBehavior)
    this))

(defun TitleAnimation.jinit_7 (this l_animationInterfaceArray l_basicColorArray l_dxArray l_dyArray l_y l_width l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "SpecialAnimation" 1 this l_animationBehavior)
    (setf (slot-value this 'f_systemWrapper) (ABSystemWrapper.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_displayInfoSingleton) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_CLEAR_COLOR) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_CLEAR_COLOR)) nil)
        (setf (JR.lexicalField this 'f_lastFrameStartTime) (jm_currentTimeMillis_0 (JR.lexicalField this 'f_systemWrapper)))
        (setf (JR.lexicalField this 'f_animationInterfaceArray) l_animationInterfaceArray)
        (setf (JR.lexicalField this 'f_sizeP) (length (JR.lexicalField this 'f_animationInterfaceArray)))
        (setf (JR.lexicalField this 'f_basicColorArray) l_basicColorArray)
        (setf (JR.lexicalField this 'f_dxArray) l_dxArray)
        (setf (JR.lexicalField this 'f_dyArray) l_dyArray)
        (setf (JR.lexicalField this 'f_y) l_y)
        (setf (JR.lexicalField this 'f_widthP) l_width)
        (jm_reset_0 this)))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this TitleAnimation))
  (let (l_currentTime l_totalTimeElapsed l_indexedAnimationBehavior)
    (cl-block jreturn
        (setf l_currentTime (jm_currentTimeMillis_0 (JR.lexicalField this 'f_systemWrapper)))
        (setf l_totalTimeElapsed (JR.i64 (- l_currentTime (JR.lexicalField this 'f_lastFrameStartTime))))
        (setf l_indexedAnimationBehavior (jm_getAnimationBehavior_0 this))
        (if (> l_totalTimeElapsed (slot-value l_indexedAnimationBehavior 'f_frameDelayTime))
            (progn
            (jm_previousFrame_0 this)
            (setf (JR.lexicalField this 'f_lastFrameStartTime) l_currentTime)))
        (if (eq (jm_getFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0)) 0)
            (progn
            (setf (slot-value l_indexedAnimationBehavior 'f_loopIndex) (JR.i32 (+ (slot-value l_indexedAnimationBehavior 'f_loopIndex) 1))))))))

    
(unless (fboundp 'jm_isComplete_0) (cl-defgeneric jm_isComplete_0 (this)))
(cl-defmethod jm_isComplete_0 ((this TitleAnimation))
  (let (l_indexedAnimationBehavior)
    (cl-block jreturn
        (setf l_indexedAnimationBehavior (jm_getAnimationBehavior_0 this))
        (if (or (or (= (slot-value l_indexedAnimationBehavior 'f_loopTotal) (JR.i32 (- 1))) (< (slot-value l_indexedAnimationBehavior 'f_loopIndex) (slot-value l_indexedAnimationBehavior 'f_loopTotal))) (/= (jm_getFrame_0 this) 0))
            (progn
            (cl-return-from jreturn nil))
            (progn
            (cl-return-from jreturn t))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this TitleAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this TitleAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this TitleAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this TitleAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this TitleAnimation) l_frame)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_sizeP))
                (cl-block jcontinue
            (jm_setFrame_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_frame))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_setLastFrame_0) (cl-defgeneric jm_setLastFrame_0 (this)))
(cl-defmethod jm_setLastFrame_0 ((this TitleAnimation))
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this (JR.i32 (- (jm_getSize_0 this) 1))))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this TitleAnimation))
  (let (l_indexedAnimationBehavior)
    (cl-block jreturn
        (jm_setLastFrame_0 this)
        (setf l_indexedAnimationBehavior (jm_getAnimationBehavior_0 this))
        (jm_reset_0 l_indexedAnimationBehavior))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this TitleAnimation))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_sizeP))
                (cl-block jcontinue
            (jm_previousFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index)))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_paintFrameXY_4) (cl-defgeneric jm_paintFrameXY_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintFrameXY_4 ((this TitleAnimation) l_graphics l_frame l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this l_frame)
        (jm_paintXY_3 this l_graphics l_x l_y))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this TitleAnimation) l_graphics l_ax l_ay)
  (let (l_x l_deltaX l_deltaY l_index)
    (cl-block jreturn
        (setf l_x 0)
        (if (/= (JR.lexicalField this 'f_widthP) (Integer.jstatic_MIN_VALUE))
            (progn
            (setf l_x (JR.idiv (JR.i32 (- (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfoSingleton)) (JR.lexicalField this 'f_widthP))) 2))))
        (setf l_deltaX 0)
        (setf l_deltaY 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_sizeP))
                (cl-block jcontinue
            (setf l_deltaX (JR.i32 (+ (aref (JR.lexicalField this 'f_dxArray) l_index) l_x)))
            (setf l_deltaY (JR.i32 (+ (aref (JR.lexicalField this 'f_dyArray) l_index) (JR.lexicalField this 'f_y))))
            (if (not (eq (aref (JR.lexicalField this 'f_basicColorArray) l_index) (JR.lexicalField this 'f_CLEAR_COLOR)))
                (progn
                (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (aref (JR.lexicalField this 'f_basicColorArray) l_index))))
            (jm_paintXY_3 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_graphics l_deltaX l_deltaY))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "TitleAnimation" "SpecialAnimation")


(JR.classPackage "TitleAnimation" "org.allbinary.animation.special")

