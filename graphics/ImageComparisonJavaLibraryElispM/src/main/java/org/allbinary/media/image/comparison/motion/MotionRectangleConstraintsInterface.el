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
;;;; package org.allbinary.media.image.comparison.motion

(defclass MotionRectangleConstraintsInterface (JObject)
  ())

(defun MotionRectangleConstraintsInterface.jnew_0 ()
  (let ((this (make-instance 'MotionRectangleConstraintsInterface)))
    (MotionRectangleConstraintsInterface.jinit_0 this)
    this))

(defun MotionRectangleConstraintsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getMaxMotionRectangles_0) (cl-defgeneric jm_getMaxMotionRectangles_0 (this)))
(cl-defmethod jm_getMaxMotionRectangles_0 ((this MotionRectangleConstraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxMotionRectangles")))

    
(unless (fboundp 'jm_getMinDimension_0) (cl-defgeneric jm_getMinDimension_0 (this)))
(cl-defmethod jm_getMinDimension_0 ((this MotionRectangleConstraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMinDimension")))

    
(unless (fboundp 'jm_getMinArea_0) (cl-defgeneric jm_getMinArea_0 (this)))
(cl-defmethod jm_getMinArea_0 ((this MotionRectangleConstraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMinArea")))

    
(unless (fboundp 'jm_getMaxDimension_0) (cl-defgeneric jm_getMaxDimension_0 (this)))
(cl-defmethod jm_getMaxDimension_0 ((this MotionRectangleConstraintsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getMaxDimension")))

    
(unless (fboundp 'jm_isTooSmall_1) (cl-defgeneric jm_isTooSmall_1 (this p1)))
(cl-defmethod jm_isTooSmall_1 ((this MotionRectangleConstraintsInterface) l_rectangle)
  (JR.throw (JR.newException "AbstractMethodError" "isTooSmall")))

    
(unless (fboundp 'jm_isAreaTooSmall_1) (cl-defgeneric jm_isAreaTooSmall_1 (this p1)))
(cl-defmethod jm_isAreaTooSmall_1 ((this MotionRectangleConstraintsInterface) l_rectangle)
  (JR.throw (JR.newException "AbstractMethodError" "isAreaTooSmall")))

    
(unless (fboundp 'jm_isTooBig_1) (cl-defgeneric jm_isTooBig_1 (this p1)))
(cl-defmethod jm_isTooBig_1 ((this MotionRectangleConstraintsInterface) l_rectangle)
  (JR.throw (JR.newException "AbstractMethodError" "isTooBig")))

    
(unless (fboundp 'jm_isValid_3) (cl-defgeneric jm_isValid_3 (this p1 p2 p3)))
(cl-defmethod jm_isValid_3 ((this MotionRectangleConstraintsInterface) l_frame l_bufferedImage l_rectangle)
  (JR.throw (JR.newException "AbstractMethodError" "isValid")))


(JR.classPackage "MotionRectangleConstraintsInterface" "org.allbinary.media.image.comparison.motion")

