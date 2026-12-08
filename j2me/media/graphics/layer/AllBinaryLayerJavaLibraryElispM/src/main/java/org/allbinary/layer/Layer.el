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
;;;; package org.allbinary.layer

(defclass Layer (JObject)
  ((f_logUtil :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_z :initform 0)
   (f_width :initform 0)
   (f_height :initform 0)
   (f_visible :initform nil)))

(defvar Layer.jcell_ID :jnone)
(defun Layer.jstatic_ID ()
  (when (eq Layer.jcell_ID :jnone) (setq Layer.jcell_ID nil) (setq Layer.jcell_ID (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 0)))
  Layer.jcell_ID)
(defun Layer.jset_ID (value) (setq Layer.jcell_ID value))
(gv-define-simple-setter Layer.jstatic_ID Layer.jset_ID)

    
(defun Layer.jnew_2 (l_width l_height)
  (let ((this (make-instance 'Layer)))
    (Layer.jinit_2 this l_width l_height)
    this))

(defun Layer.jinit_2 (this l_width l_height)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_z) 3)
    
    
    (setf (slot-value this 'f_visible) t)
  (let ()
    (cl-block jreturn
        (jm_setLayerWidth_1 this l_width)
        (jm_setLayerHeight_1 this l_height)))
  this)

    
(unless (fboundp 'jm_setPosition_3) (cl-defgeneric jm_setPosition_3 (this p1 p2 p3)))
(cl-defmethod jm_setPosition_3 ((this Layer) l_x l_y l_z)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x) l_x)
        (setf (JR.lexicalField this 'f_y) l_y)
        (setf (JR.lexicalField this 'f_z) l_z))))

    
(unless (fboundp 'jm_moveDXY_2) (cl-defgeneric jm_moveDXY_2 (this p1 p2)))
(cl-defmethod jm_moveDXY_2 ((this Layer) l_dx l_dy)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x) (JR.i32 (+ (JR.lexicalField this 'f_x) l_dx)))
        (setf (JR.lexicalField this 'f_y) (JR.i32 (+ (JR.lexicalField this 'f_y) l_dy))))))

    
(unless (fboundp 'jm_moveDXYZ_3) (cl-defgeneric jm_moveDXYZ_3 (this p1 p2 p3)))
(cl-defmethod jm_moveDXYZ_3 ((this Layer) l_dx l_dy l_dz)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x) (JR.i32 (+ (JR.lexicalField this 'f_x) l_dx)))
        (setf (JR.lexicalField this 'f_y) (JR.i32 (+ (JR.lexicalField this 'f_y) l_dy)))
        (setf (JR.lexicalField this 'f_z) (JR.i32 (+ (JR.lexicalField this 'f_z) l_dz))))))

    
(unless (fboundp 'jm_getXP_0) (cl-defgeneric jm_getXP_0 (this)))
(cl-defmethod jm_getXP_0 ((this Layer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_x)))))

    
(unless (fboundp 'jm_getYP_0) (cl-defgeneric jm_getYP_0 (this)))
(cl-defmethod jm_getYP_0 ((this Layer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_getZP_0) (cl-defgeneric jm_getZP_0 (this)))
(cl-defmethod jm_getZP_0 ((this Layer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_z)))))

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this Layer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_width)))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this Layer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_height)))))

    
(unless (fboundp 'jm_getDepth_0) (cl-defgeneric jm_getDepth_0 (this)))
(cl-defmethod jm_getDepth_0 ((this Layer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_setVisible_1) (cl-defgeneric jm_setVisible_1 (this p1)))
(cl-defmethod jm_setVisible_1 ((this Layer) l_visible)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_visible) l_visible))))

    
(unless (fboundp 'jm_isVisible_0) (cl-defgeneric jm_isVisible_0 (this)))
(cl-defmethod jm_isVisible_0 ((this Layer))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_visible)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this Layer) l_graphics)
  (let (l_commonStrings l_canvasStrings)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_canvasStrings (CanvasStrings.jm_getInstance_0))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_NOT_IMPLEMENTED) this (slot-value l_canvasStrings 'f_PAINT)))))

    
(unless (fboundp 'jm_setLayerWidth_1) (cl-defgeneric jm_setLayerWidth_1 (this p1)))
(cl-defmethod jm_setLayerWidth_1 ((this Layer) l_width)
  (let ()
    (cl-block jreturn
        (if (< l_width 0)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException"))))
        (setf (JR.lexicalField this 'f_width) l_width))))

    
(unless (fboundp 'jm_setLayerHeight_1) (cl-defgeneric jm_setLayerHeight_1 (this p1)))
(cl-defmethod jm_setLayerHeight_1 ((this Layer) l_height)
  (let ()
    (cl-block jreturn
        (if (< l_height 0)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException"))))
        (setf (JR.lexicalField this 'f_height) l_height))))

    
(unless (fboundp 'jm_toStringAppend_1) (cl-defgeneric jm_toStringAppend_1 (this p1)))
(cl-defmethod jm_toStringAppend_1 ((this Layer) l_stringBuffer)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "Layer" "org.allbinary.layer")

