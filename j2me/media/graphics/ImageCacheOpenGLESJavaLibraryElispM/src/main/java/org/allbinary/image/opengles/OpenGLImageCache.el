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
;;;; package org.allbinary.image.opengles

;ImageCacheOpenGLESJavaLibrary
(defclass OpenGLImageCache (ImageCache)
  ((f_imageCache :initform nil)
   (f_preResourceImageUtil :initform nil)
   (f_gl :initform nil)
   (f_lock :initform nil)
   (f_list :initform nil)
   (f_renderer :initform nil)))

    
(defun OpenGLImageCache.jnew_0 ()
  (let ((this (make-instance 'OpenGLImageCache)))
    (OpenGLImageCache.jinit_0 this)
    this))

(defun OpenGLImageCache.jinit_0 (this)
  (JR.superInit "ImageCache" 0 this)
    (setf (slot-value this 'f_imageCache) (ImageCacheFactory.jm_getInstance_0))
    (setf (slot-value this 'f_preResourceImageUtil) (PreResourceImageUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gl) (NullGL10.jstatic_NULL_GL10))
    (setf (slot-value this 'f_lock) (SynchObject.jnew_0))
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_renderer) (AllBinaryRendererBase3.jnew_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_addListener_1) (cl-defgeneric jm_addListener_1 (this p1)))
(cl-defmethod jm_addListener_1 ((this OpenGLImageCache) l_renderer)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_renderer) l_renderer))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this OpenGLImageCache) l_gl)
  (let (l_openGLESImage l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gl) l_gl)
        (JR.withMonitor ((JR.lexicalField this 'f_lock))
            (progn
                (setf l_index (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_list)) 1)))
                (cl-block jbreak (while (>= l_index 0)
                    (cl-block jcontinue
                (setf l_openGLESImage (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_index))
                (if (not (eq l_openGLESImage (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE)))
                    (progn
                    (jm_set_1 l_openGLESImage l_gl))))
                    (setf l_index (JR.i32 (- l_index 1))))))))))

    
(unless (fboundp 'jm_createImage_3) (cl-defgeneric jm_createImage_3 (this p1 p2 p3)))
(cl-defmethod jm_createImage_3 ((this OpenGLImageCache) l_caller l_width l_height)
  (let (l_textureSize l_image2 l_image)
    (cl-block jreturn
        (setf l_textureSize l_width)
        (if (> l_height l_width)
            (progn
            (setf l_textureSize l_height)))
        (cl-block jbreak (while (/= (JR.rem l_textureSize 4) 0)
                (cl-block jcontinue
            (setf l_textureSize (JR.i32 (+ l_textureSize 1))))))
        (setf l_width l_textureSize)
        (setf l_height l_textureSize)
        (setf l_image2 (jm_get_3 (JR.lexicalField this 'f_imageCache) l_caller l_width l_height))
        (setf l_image (jm_encapsulate_1 (JR.lexicalField this 'f_preResourceImageUtil) l_image2))
        (JR.withMonitor ((JR.lexicalField this 'f_lock))
            (if (not (eq l_image (NullImage.jstatic_NULL_IMAGE)))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_list) l_image))))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_createImageFromInputStream_2) (cl-defgeneric jm_createImageFromInputStream_2 (this p1 p2)))
(cl-defmethod jm_createImageFromInputStream_2 ((this OpenGLImageCache) l_key l_inputStream)
  (if (or (and l_inputStream (with-no-warnings (cl-next-method-p)) (cl-find-class 'InputStream) (not (JR.instanceOf l_inputStream 'InputStream)))) (cl-call-next-method)
  (let (l_cachedImage l_image)
    (cl-block jreturn
        (setf l_cachedImage (jm_getWithKey_1 (JR.lexicalField this 'f_imageCache) l_key))
        (setf l_image (jm_encapsulate_1 (JR.lexicalField this 'f_preResourceImageUtil) l_cachedImage))
        (JR.withMonitor ((JR.lexicalField this 'f_lock))
            (if (not (eq l_image (NullImage.jstatic_NULL_IMAGE)))
                (progn
                (jm_add_1 (JR.lexicalField this 'f_list) l_image))))
        (cl-return-from jreturn l_image)))))

    
(unless (fboundp 'jm_getGlP_0) (cl-defgeneric jm_getGlP_0 (this)))
(cl-defmethod jm_getGlP_0 ((this OpenGLImageCache))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gl)))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this OpenGLImageCache) l_image)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (JR.withMonitor ((JR.lexicalField this 'f_lock))
                (if (jm_contains_1 (JR.lexicalField this 'f_list) l_image)
                    (progn
                    (JR.throw (JR.newException "RuntimeException"))))
                (jm_add_1 (JR.lexicalField this 'f_list) l_image))
            (jm_add_1 (JR.lexicalField this 'f_renderer) l_image)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OpenGLImageCache" "ImageCache")


(JR.classPackage "OpenGLImageCache" "org.allbinary.image.opengles")

