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
;;;; package org.allbinary.media.image

(defclass ImageModifierUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_resourceCallbackStrings :initform nil)
   (f_playnUtil :initform nil)
   (f_alphaArray :initform nil)))

(defclass ImageModifierUtil_ImageCopyCallback (JObject)
  ((f_imageModifierUtil :initform nil)
   (f_imageArray :initform nil)
   (f_index :initform 0)
   (f_image :initform nil)
   (f_image3 :initform nil)))

(JR.registerInterfaces (quote ImageModifierUtil_ImageCopyCallback) (quote (Callback )))

        
(defun ImageModifierUtil_ImageCopyCallback.jnew_5 (l_imageModifierUtil l_imageArray l_index l_image l_image3)
  (let ((this (make-instance 'ImageModifierUtil_ImageCopyCallback)))
    (JR.rememberOuter this)
    (ImageModifierUtil_ImageCopyCallback.jinit_5 this l_imageModifierUtil l_imageArray l_index l_image l_image3)
    this))

(defun ImageModifierUtil_ImageCopyCallback.jinit_5 (this l_imageModifierUtil l_imageArray l_index l_image l_image3)
        
        
        
        
        
  (let ()
    (cl-block jreturn
            (setf (JR.lexicalField this 'f_imageModifierUtil) l_imageModifierUtil)
            (setf (JR.lexicalField this 'f_imageArray) l_imageArray)
            (setf (JR.lexicalField this 'f_index) l_index)
            (setf (JR.lexicalField this 'f_image) l_image)
            (setf (JR.lexicalField this 'f_image3) l_image3)))
  this)

        
(unless (fboundp 'jm_onSuccess_1) (cl-defgeneric jm_onSuccess_1 (this p1)))
(cl-defmethod jm_onSuccess_1 ((this ImageModifierUtil_ImageCopyCallback) l_resource)
  (let (l_logUtil l_resourceCallbackStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_resourceCallbackStrings (slot-value (JR.lexicalField this 'f_imageModifierUtil) 'f_resourceCallbackStrings))
            (jm_putF_3 l_logUtil (JR.concat (slot-value l_resourceCallbackStrings 'f_DONE) (jm_getName_0 (JR.lexicalField this 'f_image))) this (slot-value l_resourceCallbackStrings 'f_HANDLE_IMAGE))
            (jm_copy_4 (JR.lexicalField this 'f_imageModifierUtil) (JR.lexicalField this 'f_imageArray) (JR.lexicalField this 'f_index) (JR.lexicalField this 'f_image) (JR.lexicalField this 'f_image3)))))

        
(unless (fboundp 'jm_onFailure_1) (cl-defgeneric jm_onFailure_1 (this p1)))
(cl-defmethod jm_onFailure_1 ((this ImageModifierUtil_ImageCopyCallback) l_e)
  (let (l_logUtil l_resourceCallbackStrings)
    (cl-block jreturn
            (setf l_logUtil (LogUtil.jm_getInstance_0))
            (setf l_resourceCallbackStrings (slot-value (JR.lexicalField this 'f_imageModifierUtil) 'f_resourceCallbackStrings))
            (jm_put_4 l_logUtil (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (slot-value (JR.lexicalField this 'f_imageModifierUtil) 'f_commonStrings) 'f_EXCEPTION_LABEL)) (slot-value l_resourceCallbackStrings 'f_ERROR)) (jm_getName_0 (JR.lexicalField this 'f_image)))) this (slot-value l_resourceCallbackStrings 'f_HANDLE_IMAGE) l_e))))
(JR.inheritStatics "ImageModifierUtil_ImageCopyCallback" "Callback")


(defun ImageModifierUtil.jnew_0 ()
  (let ((this (make-instance 'ImageModifierUtil)))
    (ImageModifierUtil.jinit_0 this)
    this))

(defun ImageModifierUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_resourceCallbackStrings) (ResourceCallbackStrings.jm_getInstance_0))
    (setf (slot-value this 'f_playnUtil) (HTMLPlaynUtil.jm_getInstance_0))
    
  this)

    
(defun ImageModifierUtil.jm_getInstanceOrCreate_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ImageModifierUtil.jnew_0)))))

    
(unless (fboundp 'jm_setColor_4) (cl-defgeneric jm_setColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setColor_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_basicColor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_changeColor_4) (cl-defgeneric jm_changeColor_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_changeColor_4 ((this ImageModifierUtil) l_unusedOriginalImage l_image l_imageIndex l_basicColor)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setAlpha_4) (cl-defgeneric jm_setAlpha_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setAlpha_4 ((this ImageModifierUtil) l_originalImage l_image l_imageIndex l_alpha)
  (let (l_alphaF l_alphaFloat)
    (cl-block jreturn
        (setf l_alphaF (float l_alpha))
        (setf l_alphaFloat (/ l_alphaF 255.0))
        (jm_setAlphaF_4 this l_originalImage l_image l_imageIndex l_alphaFloat))))

    
(unless (fboundp 'jm_setAlphaF_4) (cl-defgeneric jm_setAlphaF_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setAlphaF_4 ((this ImageModifierUtil) l_originalImage l_image l_imageIndex l_alpha)
  (let ()
    (cl-block jreturn
        (if (aref (JR.lexicalField this 'f_alphaArray) l_imageIndex)
            (progn
            (setf (aref (JR.lexicalField this 'f_alphaArray) l_imageIndex) nil)
            (jm_setAlpha2_4 this l_originalImage l_image l_imageIndex l_alpha))))))

    
(unless (fboundp 'jm_setAlpha2_4) (cl-defgeneric jm_setAlpha2_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_setAlpha2_4 ((this ImageModifierUtil) l_originalImage l_image l_imageIndex l_alpha)
  (let (l_htmlImage l_canvasImage l_originalPlaynImage l_canvas)
    (cl-block jreturn
        (setf l_htmlImage l_image)
        (setf l_canvasImage (jm_getImage_0 l_htmlImage))
        (setf l_originalPlaynImage (jm_getImage_0 l_originalImage))
        (setf l_canvas (jm_getCanvas_1 (JR.lexicalField this 'f_playnUtil) l_canvasImage))
        (jm_clear_0 l_canvas)
        (jm_setAlpha_1 l_canvas l_alpha)
        (jm_draw_3 l_canvas l_originalPlaynImage 0 0))))

    
(unless (fboundp 'jm_setAlpha3_2) (cl-defgeneric jm_setAlpha3_2 (this p1 p2)))
(cl-defmethod jm_setAlpha3_2 ((this ImageModifierUtil) l_image l_alpha)
  (let (l_alphaF l_alphaFloat l_htmlImage l_canvasImage l_canvas)
    (cl-block jreturn
        (setf l_alphaF l_alpha)
        (setf l_alphaFloat (/ l_alphaF 255.0))
        (setf l_htmlImage l_image)
        (setf l_canvasImage (jm_getImage_0 l_htmlImage))
        (setf l_canvas (jm_getCanvas_1 (JR.lexicalField this 'f_playnUtil) l_canvasImage))
        (jm_setAlpha_1 l_canvas l_alphaFloat))))

    
(unless (fboundp 'jm_getImageArray_1) (cl-defgeneric jm_getImageArray_1 (this p1)))
(cl-defmethod jm_getImageArray_1 ((this ImageModifierUtil) l_originalImageArray)
  (let (l_size l_imageArray l_index)
    (cl-block jreturn
        (setf l_size (length l_originalImageArray))
        (setf (JR.lexicalField this 'f_alphaArray) (JR.tagArray "Z" (JR.newArray nil l_size)))
        (setf l_imageArray (JR.newArray nil l_size))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref l_imageArray l_index) (aref l_originalImageArray l_index))
            (jm_handleImage_3 this l_imageArray l_index (aref l_originalImageArray l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_imageArray))))

    
(unless (fboundp 'jm_handleImage_3) (cl-defgeneric jm_handleImage_3 (this p1 p2 p3)))
(cl-defmethod jm_handleImage_3 ((this ImageModifierUtil) l_imageArray l_index l_image)
  (let (l_image3 l_callback)
    (cl-block jreturn
        (setf l_image3 (jm_getImage_0 l_image))
        (if (not (null l_image3))
            (progn
            (if (or (or (jm_isReady_0 l_image3) (<= (JR.i32 (+ (jm_width_0 l_image3) (jm_height_0 l_image3))) 0)) (eq (jm_getName_0 l_image) (slot-value (JR.lexicalField this 'f_resourceCallbackStrings) 'f_FROM_DATA)))
                (progn
                (jm_copy_4 this l_imageArray l_index l_image l_image3))
                (progn
                (setf l_callback (let ((*JR.enclosingInstance* this)) (ImageModifierUtil_ImageCopyCallback.jnew_5 this l_imageArray l_index l_image l_image3)))
                (jm_addCallback_1 l_image3 l_callback))))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_resourceCallbackStrings) 'f_NULL) (JR.boolean (jm_isMutable_0 l_image))) this (slot-value (JR.lexicalField this 'f_resourceCallbackStrings) 'f_HANDLE_IMAGE)))))))

    
(unless (fboundp 'jm_copy_4) (cl-defgeneric jm_copy_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_copy_4 ((this ImageModifierUtil) l_imageArray l_index l_image l_image3)
  (let (l_image2 l_graphics)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_image2 (Image.jm_createImageWH_2 (JR.i32 (jm_width_0 l_image3)) (JR.i32 (jm_height_0 l_image3))))
            (setf l_graphics (jm_getGraphics_0 l_image2))
            (jm_drawImage_4 l_graphics l_image 0 0 (Anchor.jstatic_TOP_LEFT))
            (setf (aref l_imageArray l_index) l_image2)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION_LABEL) (slot-value (JR.lexicalField this 'f_resourceCallbackStrings) 'f_DONE)) this (slot-value (JR.lexicalField this 'f_resourceCallbackStrings) 'f_HANDLE_IMAGE)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_reset_0) (cl-defgeneric jm_reset_0 (this)))
(cl-defmethod jm_reset_0 ((this ImageModifierUtil))
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_alphaArray)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_alphaArray) l_index) t))
                (setf l_index (JR.i32 (+ l_index 1)))))))))


(JR.classPackage "ImageModifierUtil" "org.allbinary.media.image")

