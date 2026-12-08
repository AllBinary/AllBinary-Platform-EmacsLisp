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
;;;; package org.allbinary.animation

(defclass Animation (JObject)
  ((f_basicSetColorUtil :initform nil)
   (f_basicColor :initform nil)
   (f_colorP :initform 0)
   (f_changeBasicColorP :initform nil)
   (f_changeColorP :initform 0)
   (f_alphaP :initform 0)))

(JR.registerInterfaces (quote Animation) (quote (AnimationInterface OpenGLSurfaceChangedInterface )))

    
(defun Animation.jnew_0 ()
  (let ((this (make-instance 'Animation)))
    (Animation.jinit_0 this)
    this))

(defun Animation.jinit_0 (this)
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE))
    
    (setf (slot-value this 'f_changeBasicColorP) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_NULL_COLOR))
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setAlpha_1) (cl-defgeneric jm_setAlpha_1 (this p1)))
(cl-defmethod jm_setAlpha_1 ((this Animation) l_alpha)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_alphaP) l_alpha))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this Animation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this Animation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP3_3 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this) (jm_getColor_0 this)))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this Animation) l_graphics l_x l_y l_z)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isThreed_0) (cl-defgeneric jm_isThreed_0 (this)))
(cl-defmethod jm_isThreed_0 ((this Animation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this Animation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this Animation) l_basicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor)
        (setf (JR.lexicalField this 'f_colorP) (jm_intValue_0 (JR.lexicalField this 'f_basicColor))))))

    
(unless (fboundp 'jm_setBackgroundBasicColorP_1) (cl-defgeneric jm_setBackgroundBasicColorP_1 (this p1)))
(cl-defmethod jm_setBackgroundBasicColorP_1 ((this Animation) l_basicColor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getChangeBasicColor_0) (cl-defgeneric jm_getChangeBasicColor_0 (this)))
(cl-defmethod jm_getChangeBasicColor_0 ((this Animation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_changeBasicColorP)))))

    
(unless (fboundp 'jm_changeBasicColor_1) (cl-defgeneric jm_changeBasicColor_1 (this p1)))
(cl-defmethod jm_changeBasicColor_1 ((this Animation) l_basicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_changeBasicColorP) l_basicColor)
        (setf (JR.lexicalField this 'f_changeColorP) (jm_intValue_0 (JR.lexicalField this 'f_changeBasicColorP))))))

    
(unless (fboundp 'jm_getChangeColor_0) (cl-defgeneric jm_getChangeColor_0 (this)))
(cl-defmethod jm_getChangeColor_0 ((this Animation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_changeColorP)))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this Animation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_colorP)))))

    
(unless (fboundp 'jm_setScale_2) (cl-defgeneric jm_setScale_2 (this p1 p2)))
(cl-defmethod jm_setScale_2 ((this Animation) l_scaleX l_scaleY)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setMaxScale_2) (cl-defgeneric jm_setMaxScale_2 (this p1 p2)))
(cl-defmethod jm_setMaxScale_2 ((this Animation) l_maxScaleX l_maxScaleY)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this Animation) l_gl)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setDx_1) (cl-defgeneric jm_setDx_1 (this p1)))
(cl-defmethod jm_setDx_1 ((this Animation) l_dx)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getDx_0) (cl-defgeneric jm_getDx_0 (this)))
(cl-defmethod jm_getDx_0 ((this Animation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_setDy_1) (cl-defgeneric jm_setDy_1 (this p1)))
(cl-defmethod jm_setDy_1 ((this Animation) l_dy)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getDy_0) (cl-defgeneric jm_getDy_0 (this)))
(cl-defmethod jm_getDy_0 ((this Animation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))
(JR.inheritStatics "Animation" "AnimationInterface")
(JR.inheritStatics "Animation" "OpenGLSurfaceChangedInterface")


(JR.classPackage "Animation" "org.allbinary.animation")

