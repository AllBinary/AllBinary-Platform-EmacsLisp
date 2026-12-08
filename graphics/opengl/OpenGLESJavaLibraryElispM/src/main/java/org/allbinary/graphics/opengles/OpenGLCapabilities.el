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
;;;; package org.allbinary.graphics.opengles

(defclass OpenGLCapabilities (JObject)
  ((f_logUtil :initform nil)
   (f_CUSTOM_GL_SURFACE_VIEW :initform nil)
   (f_stringUtil :initform nil)
   (f_initialized :initform nil)
   (f_glVersionString :initform nil)
   (f_glShaderVersionString :initform nil)
   (f_shaderVersion :initform 0)
   (f_glRenderer :initform nil)
   (f_glVendor :initform nil)
   (f_glExtensions :initform nil)
   (f_possiblyAccelerated :initform nil)
   (f_acceleratedString :initform nil)
   (f_maxTextureSize :initform 0)
   (f_VERSION_1_0 :initform nil)
   (f_VERSION_1_1 :initform nil)
   (f_VERSION_2_0 :initform nil)
   (f_VERSION_3_0 :initform nil)
   (f_VERSION_3_1 :initform nil)
   (f_VERSION_3_2 :initform nil)
   (f_VERSION_HIGHER_THAN_EXISTS :initform nil)
   (f_VERSION_UNK :initform nil)
   (f_GL_EXT_GPU_SHADER_100 :initform nil)
   (f_GL_EXT_GPU_SHADER4 :initform nil)
   (f_glVersion :initform nil)
   (f_glInstanceVersion :initform nil)
   (f_glExtensionDrawTexture :initform nil)
   (f_glThreedDrawTexture :initform nil)
   (f_glExtensionGPUShader4 :initform nil)
   (f_glExtensionGPUShader100 :initform nil)
   (f_vertexBufferObjectSupport :initform nil)))

(defvar OpenGLCapabilities.jcell_instance :jnone)
(defun OpenGLCapabilities.jstatic_instance ()
  (when (eq OpenGLCapabilities.jcell_instance :jnone) (setq OpenGLCapabilities.jcell_instance nil) (setq OpenGLCapabilities.jcell_instance (OpenGLCapabilities.jnew_0)))
  OpenGLCapabilities.jcell_instance)
(defun OpenGLCapabilities.jset_instance (value) (setq OpenGLCapabilities.jcell_instance value))
(gv-define-simple-setter OpenGLCapabilities.jstatic_instance OpenGLCapabilities.jset_instance)

    
(defun OpenGLCapabilities.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OpenGLCapabilities.jstatic_instance)))))

    
(defun OpenGLCapabilities.jnew_0 ()
  (let ((this (make-instance 'OpenGLCapabilities)))
    (OpenGLCapabilities.jinit_0 this)
    this))

(defun OpenGLCapabilities.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_CUSTOM_GL_SURFACE_VIEW) t)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_initialized) nil)
    (setf (slot-value this 'f_glVersionString) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_glShaderVersionString) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_shaderVersion) 0)
    (setf (slot-value this 'f_glRenderer) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_glVendor) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_glExtensions) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_acceleratedString) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_maxTextureSize) 64)
    (setf (slot-value this 'f_VERSION_1_0) "1.0")
    (setf (slot-value this 'f_VERSION_1_1) "1.1")
    (setf (slot-value this 'f_VERSION_2_0) "2.0")
    (setf (slot-value this 'f_VERSION_3_0) "3.0")
    (setf (slot-value this 'f_VERSION_3_1) "3.1")
    (setf (slot-value this 'f_VERSION_3_2) "3.2")
    (setf (slot-value this 'f_VERSION_HIGHER_THAN_EXISTS) "999.999")
    (setf (slot-value this 'f_VERSION_UNK) "Unk")
    (setf (slot-value this 'f_GL_EXT_GPU_SHADER_100) "GL_ARB_shading_language_100")
    (setf (slot-value this 'f_GL_EXT_GPU_SHADER4) "GL_EXT_gpu_shader4")
    (setf (slot-value this 'f_glVersion) (JR.lexicalField this 'f_glVersionString))
    (setf (slot-value this 'f_glInstanceVersion) (JR.lexicalField this 'f_VERSION_UNK))
    
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initialized)))))

    
(unless (fboundp 'jm_requireInitialization_0) (cl-defgeneric jm_requireInitialization_0 (this)))
(cl-defmethod jm_requireInitialization_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initCapabilities_1) (cl-defgeneric jm_initCapabilities_1 (this p1)))
(cl-defmethod jm_initCapabilities_1 ((this OpenGLCapabilities) l_gl)
  (let (l_METHOD_NAME l_features l_openGLFeatureFactory l_openGLImageSpecificFactory l_stringBuffer l_GL_SHADING_LANGUAGE_VERSION l_startIndex l_commonStrings l_stringUtil l_maxTextureSizeArray)
    (cl-block jreturn
        (setf l_METHOD_NAME "initGLCapabilities")
        (condition-case jcaught (progn
            (setf l_features (Features.jm_getInstance_0))
            (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
            (setf l_openGLImageSpecificFactory (OpenGLImageSpecificFactory.jm_getInstance_0))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf (JR.lexicalField this 'f_glVersionString) (jm_glGetString_1 l_gl (GL10.jstatic_GL_VERSION)))
            (setf l_GL_SHADING_LANGUAGE_VERSION #x8b8c)
            (setf (JR.lexicalField this 'f_glShaderVersionString) (jm_glGetString_1 l_gl l_GL_SHADING_LANGUAGE_VERSION))
            (if (null (JR.lexicalField this 'f_glShaderVersionString))
                (progn
                (setf (JR.lexicalField this 'f_glShaderVersionString) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))))
            (condition-case jcaught (progn
                (if (and (not (null (JR.lexicalField this 'f_glShaderVersionString))) (>= (JR.indexOf (JR.lexicalField this 'f_glShaderVersionString) ?\.) 0))
                    (progn
                    (setf l_startIndex (JR.lastIndexOf (JR.lexicalField this 'f_glShaderVersionString) 32))
                    (if (>= l_startIndex 0)
                        (progn
                        (setf (JR.lexicalField this 'f_glShaderVersionString) (JR.substring (JR.lexicalField this 'f_glShaderVersionString) (JR.i32 (+ l_startIndex 1))))))
                    (setf (JR.lexicalField this 'f_shaderVersion) (Integer.jm_parseInt_1 (JR.replace (JR.lexicalField this 'f_glShaderVersionString) (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this l_METHOD_NAME l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (setf (JR.lexicalField this 'f_glRenderer) (jm_glGetString_1 l_gl (GL10.jstatic_GL_RENDERER)))
            (setf (JR.lexicalField this 'f_glVendor) (jm_glGetString_1 l_gl (GL10.jstatic_GL_VENDOR)))
            (setf (JR.lexicalField this 'f_glExtensions) (jm_glGetString_1 l_gl (GL10.jstatic_GL_EXTENSIONS)))
            (if (>= (JR.indexOf (JR.lexicalField this 'f_glExtensions) (JR.lexicalField this 'f_GL_EXT_GPU_SHADER_100)) 0)
                (progn
                (setf (JR.lexicalField this 'f_glExtensionGPUShader100) t))
                (progn
                (setf (JR.lexicalField this 'f_glExtensionGPUShader100) nil)))
            (if (>= (JR.indexOf (JR.lexicalField this 'f_glExtensions) (JR.lexicalField this 'f_GL_EXT_GPU_SHADER4)) 0)
                (progn
                (setf (JR.lexicalField this 'f_glExtensionGPUShader4) t))
                (progn
                (setf (JR.lexicalField this 'f_glExtensionGPUShader4) nil)))
            (if (null (JR.lexicalField this 'f_glRenderer))
                (progn
                (setf (JR.lexicalField this 'f_glRenderer) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))))
            (if (>= (JR.indexOf (JR.toLowerCase (JR.lexicalField this 'f_glRenderer)) "pixelflinger") 0)
                (progn
                (setf (JR.lexicalField this 'f_acceleratedString) (JR.concat "Probably Not for " (JR.lexicalField this 'f_glRenderer)))
                (setf (JR.lexicalField this 'f_possiblyAccelerated) nil))
                (progn
                (setf (JR.lexicalField this 'f_acceleratedString) (JR.concat "Probably for " (JR.lexicalField this 'f_glRenderer)))
                (setf (JR.lexicalField this 'f_possiblyAccelerated) t)))
            (setf (JR.lexicalField this 'f_glExtensionDrawTexture) nil)
            (if (null (JR.lexicalField this 'f_glVersionString))
                (progn
                (setf (JR.lexicalField this 'f_glVersionString) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
                (setf (JR.lexicalField this 'f_glVersion) (JR.lexicalField this 'f_VERSION_UNK)))
                (if (>= (JR.indexOf (JR.lexicalField this 'f_glVersionString) " 1.0") 0)
                (progn
                (setf (JR.lexicalField this 'f_glVersion) (JR.lexicalField this 'f_VERSION_1_0)))
                (if (>= (JR.indexOf (JR.lexicalField this 'f_glVersionString) " 1.1") 0)
                (progn
                (setf (JR.lexicalField this 'f_glVersion) (JR.lexicalField this 'f_VERSION_1_1)))
                (progn
                (setf (JR.lexicalField this 'f_glVersion) (JR.lexicalField this 'f_VERSION_UNK))))))
            (if (JR.instanceOf l_gl 'GL11)
                (progn
                (setf (JR.lexicalField this 'f_glInstanceVersion) (JR.lexicalField this 'f_VERSION_1_1)))
                (if (JR.instanceOf l_gl 'GL10)
                (progn
                (setf (JR.lexicalField this 'f_glInstanceVersion) (JR.lexicalField this 'f_VERSION_1_0)))))
            (if (null (JR.lexicalField this 'f_glVendor))
                (progn
                (setf (JR.lexicalField this 'f_glVendor) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))))
            (if (null (JR.lexicalField this 'f_glExtensions))
                (progn
                (setf (JR.lexicalField this 'f_glExtensions) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))))
            (if (JR.lexicalField this 'f_possiblyAccelerated)
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendboolean_1 (jm_append_1 (jm_appendboolean_1 (jm_append_1 (StringMaker.jnew_0) "VBO:?") (eq (JR.lexicalField this 'f_glInstanceVersion) (JR.lexicalField this 'f_VERSION_1_1))) "||") (jm_isExtension_1 this (slot-value l_openGLFeatureFactory 'f_OPENGL_VERTEX_BUFFER_OBJECT)))) this l_METHOD_NAME)
                (if (or (eq (JR.lexicalField this 'f_glInstanceVersion) (JR.lexicalField this 'f_VERSION_1_1)) (jm_isExtension_1 this (slot-value l_openGLFeatureFactory 'f_OPENGL_VERTEX_BUFFER_OBJECT)))
                    (progn
                    (if (AndroidUtil.jm_isAndroid_0)
                        (progn
                        (PreLogUtil.jm_put_3 "VBO implementation was detected, but disabled by default for Android" this l_METHOD_NAME))
                        (progn
                        (PreLogUtil.jm_put_3 "VBO implementation was detected, but disabled for now" this l_METHOD_NAME)))))))
            (setf l_stringUtil (StringUtil.jm_getInstance_0))
            (if (jm_isDefault_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL_AUTO_SELECT))
                (progn
                (if (JR.lexicalField this 'f_vertexBufferObjectSupport)
                    (progn
                    (jm_setImageFactory_1 l_openGLImageSpecificFactory (OpenGLESGL11VBOImageFactory.jnew_0)))
                    (progn
                    (jm_append_1 l_stringBuffer "OpenGL is on but ")
                    (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (slot-value l_openGLFeatureFactory 'f_OPENGL_DRAW_TEXTURE)))
                    (jm_append_1 l_stringBuffer " was not available")
                    (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
                    (jm_setImageFactory_1 l_openGLImageSpecificFactory (OpenGLESGL10ImageFactory.jnew_0)))))
                (progn
                (jm_append_1 l_stringBuffer (jm_toString_1 l_stringUtil (slot-value l_openGLFeatureFactory 'f_OPENGL_AUTO_SELECT)))
                (jm_append_1 l_stringBuffer " is not on")
                (PreLogUtil.jm_put_3 (jm_toString_0 l_stringBuffer) this l_METHOD_NAME)
                (jm_setImageFactory_1 l_openGLImageSpecificFactory (OpenGLESGL10ImageFactory.jnew_0))))
            (setf l_maxTextureSizeArray (JR.tagArray "I" (JR.newArray 0 1)))
            (jm_glGetIntegerv_3 l_gl (GL10.jstatic_GL_MAX_TEXTURE_SIZE) l_maxTextureSizeArray 0)
            (setf (JR.lexicalField this 'f_maxTextureSize) (aref l_maxTextureSizeArray 0))
            (setf (JR.lexicalField this 'f_initialized) t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this l_METHOD_NAME l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_isExtension_1) (cl-defgeneric jm_isExtension_1 (this p1)))
(cl-defmethod jm_isExtension_1 ((this OpenGLCapabilities) l_gameFeature)
  (let (l_index)
    (cl-block jreturn
        (setf l_index (JR.indexOf (JR.lexicalField this 'f_glExtensions) (jm_getName_0 l_gameFeature)))
        (if (>= l_index 0)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isGlExtensionDrawTexture_0) (cl-defgeneric jm_isGlExtensionDrawTexture_0 (this)))
(cl-defmethod jm_isGlExtensionDrawTexture_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_glExtensionDrawTexture)))))

    
(unless (fboundp 'jm_isGlExtensionGPUShader100_0) (cl-defgeneric jm_isGlExtensionGPUShader100_0 (this)))
(cl-defmethod jm_isGlExtensionGPUShader100_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_glExtensionGPUShader100)))))

    
(unless (fboundp 'jm_isGlExtensionGPUShader4_0) (cl-defgeneric jm_isGlExtensionGPUShader4_0 (this)))
(cl-defmethod jm_isGlExtensionGPUShader4_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_glExtensionGPUShader4)))))

    
(unless (fboundp 'jm_getGlVersion_0) (cl-defgeneric jm_getGlVersion_0 (this)))
(cl-defmethod jm_getGlVersion_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_glVersion)))))

    
(unless (fboundp 'jm_getGlVersionString_0) (cl-defgeneric jm_getGlVersionString_0 (this)))
(cl-defmethod jm_getGlVersionString_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_glVersionString)))))

    
(unless (fboundp 'jm_getGlShaderVersion_0) (cl-defgeneric jm_getGlShaderVersion_0 (this)))
(cl-defmethod jm_getGlShaderVersion_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_glShaderVersionString)))))

    
(unless (fboundp 'jm_isGlThreedDrawTexture_0) (cl-defgeneric jm_isGlThreedDrawTexture_0 (this)))
(cl-defmethod jm_isGlThreedDrawTexture_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_glThreedDrawTexture)))))

    
(unless (fboundp 'jm_getGlRenderer_0) (cl-defgeneric jm_getGlRenderer_0 (this)))
(cl-defmethod jm_getGlRenderer_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_glRenderer)))))

    
(unless (fboundp 'jm_isVertexBufferObjectSupport_0) (cl-defgeneric jm_isVertexBufferObjectSupport_0 (this)))
(cl-defmethod jm_isVertexBufferObjectSupport_0 ((this OpenGLCapabilities))
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (cl-return-from jreturn (JR.lexicalField this 'f_vertexBufferObjectSupport)))))

    
(unless (fboundp 'jm_isTextureSizeValid_1) (cl-defgeneric jm_isTextureSizeValid_1 (this p1)))
(cl-defmethod jm_isTextureSizeValid_1 ((this OpenGLCapabilities) l_widthAndHeight)
  (let ()
    (cl-block jreturn
        (jm_requireInitialization_0 this)
        (if (>= (JR.lexicalField this 'f_maxTextureSize) l_widthAndHeight)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this OpenGLCapabilities))
  (let (l_commonSeps l_stringBuffer l_tokenizer l_list l_size l_index l_commonStrings)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "GL_VERSION: ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_glVersionString))
        (jm_append_1 l_stringBuffer " GL_SHADING_LANGUAGE_VERSION: ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_glShaderVersionString))
        (jm_append_1 l_stringBuffer " GL_RENDERER: ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_glRenderer))
        (jm_append_1 l_stringBuffer " GL_VENDOR: ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_glVendor))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer " Is Accelerated: ")
        (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_acceleratedString))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer " VBO Support: ")
        (jm_appendboolean_1 l_stringBuffer (jm_isVertexBufferObjectSupport_0 this))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer " Max Texture Size: ")
        (jm_appendint_1 l_stringBuffer (JR.lexicalField this 'f_maxTextureSize))
        (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 l_stringBuffer " GL_EXTENSIONS: ")
        (condition-case jcaught (progn
            (setf l_tokenizer (Tokenizer.jnew_1 (slot-value l_commonSeps 'f_SPACE)))
            (setf l_list (jm_getTokensFromString_2 l_tokenizer (JR.lexicalField this 'f_glExtensions) (BasicArrayListD.jnew_0)))
            (setf l_size (jm_size_0 l_list))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (jm_append_1 l_stringBuffer (slot-value l_commonSeps 'f_NEW_LINE))
                (jm_append_1 l_stringBuffer (jm_toString_1 (JR.lexicalField this 'f_stringUtil) (aref (slot-value l_list 'f_objectArray) l_index))))
                    (setf l_index (JR.i32 (+ l_index 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_TOSTRING) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "OpenGLCapabilities" "org.allbinary.graphics.opengles")

