;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package javax.microedition.lcdui

;PlatformNullImageJavaLibrary
(defclass PlatformImage (JObject)
  ())

(defun PlatformImage.jnew_0 ()
  (let ((this (make-instance 'PlatformImage)))
    (PlatformImage.jinit_0 this)
    this))

(defun PlatformImage.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getImage_1) (cl-defgeneric jm_getImage_1 (this p1)))
(cl-defmethod jm_getImage_1 ((this PlatformImage) l_graphicsSurface2)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullImage.jstatic_NULL_IMAGE)))))

    
(unless (fboundp 'jm_getSurfaceWidth_2) (cl-defgeneric jm_getSurfaceWidth_2 (this p1 p2)))
(cl-defmethod jm_getSurfaceWidth_2 ((this PlatformImage) l_graphicsSurface2 l_width)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_width))))

    
(unless (fboundp 'jm_getSurfaceHeight_2) (cl-defgeneric jm_getSurfaceHeight_2 (this p1 p2)))
(cl-defmethod jm_getSurfaceHeight_2 ((this PlatformImage) l_graphicsSurface2 l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_height))))

    
(unless (fboundp 'jm_getWidth_2) (cl-defgeneric jm_getWidth_2 (this p1 p2)))
(cl-defmethod jm_getWidth_2 ((this PlatformImage) l_image l_width)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_width))))

    
(unless (fboundp 'jm_getHeight_2) (cl-defgeneric jm_getHeight_2 (this p1 p2)))
(cl-defmethod jm_getHeight_2 ((this PlatformImage) l_image l_height)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn l_height))))

    
(unless (fboundp 'jm_getGraphics_4) (cl-defgeneric jm_getGraphics_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getGraphics_4 ((this PlatformImage) l_graphicsSurface l_width l_height l_image)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_drawImage_6) (cl-defgeneric jm_drawImage_6 (this p1 p2 p3 p4 p5 p6)))
(cl-defmethod jm_drawImage_6 ((this PlatformImage) l_image l_x l_y l_anchor l_g2 l_g)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_drawRegion_10) (cl-defgeneric jm_drawRegion_10 (this p1 p2 p3 p4 p5 p6 p7 p8 p9 p10)))
(cl-defmethod jm_drawRegion_10 ((this PlatformImage) l_image l_x_src l_y_src l_width l_height l_transform l_x_dst l_y_dst l_anchor l_g)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getRGB_8) (cl-defgeneric jm_getRGB_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_getRGB_8 ((this PlatformImage) l_argb l_offset l_scanlength l_x l_y l_width l_height l_image)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setRGB_8) (cl-defgeneric jm_setRGB_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_setRGB_8 ((this PlatformImage) l_argb l_offset l_scanlength l_x l_y l_width l_height l_image)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getData_1) (cl-defgeneric jm_getData_1 (this p1)))
(cl-defmethod jm_getData_1 ((this PlatformImage) l_image)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY)))))


(JR.classPackage "PlatformImage" "javax.microedition.lcdui")

