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
;;;; package org.allbinary.emulator.device

;TTF
(defclass TrueTypeFontUtil (TrueTypeFontUtilBase)
  ((f_preResourceImageUtil :initform nil)
   (f_widthFloatArray :initform nil)
   (f_fontImage :initform nil)
   (f_widthScale :initform 0.0)))

(defvar TrueTypeFontUtil.jcell_instance :jnone)
(defun TrueTypeFontUtil.jstatic_instance ()
  (when (eq TrueTypeFontUtil.jcell_instance :jnone) (setq TrueTypeFontUtil.jcell_instance nil) (setq TrueTypeFontUtil.jcell_instance (TrueTypeFontUtil.jnew_0)))
  TrueTypeFontUtil.jcell_instance)
(defun TrueTypeFontUtil.jset_instance (value) (setq TrueTypeFontUtil.jcell_instance value))
(gv-define-simple-setter TrueTypeFontUtil.jstatic_instance TrueTypeFontUtil.jset_instance)

    
(defun TrueTypeFontUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TrueTypeFontUtil.jstatic_instance)))))

    
(defun TrueTypeFontUtil.jnew_0 ()
  (let ((this (make-instance 'TrueTypeFontUtil)))
    (TrueTypeFontUtil.jinit_0 this)
    this))

(defun TrueTypeFontUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "TrueTypeFontUtilBase" 1 this 2)
    (setf (slot-value this 'f_preResourceImageUtil) (PreResourceImageUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_fontImage) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
     nil)
        (if (AvianUtil.jm_isAvian_0)
            (progn
            (setf (JR.lexicalField this 'f_widthFloatArray) (vector 1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 961.0 961.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 952.0 952.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0 1504.0)))
            (progn
            (setf (JR.lexicalField this 'f_widthFloatArray) (vector 1504.0 967.0 527.0 961.0 957.0 1087.0 920.0 954.0 973.0 961.0 955.0 1296.0 1013.0 1106.0 1167.0 815.0 815.0 1216.0 1110.0 170.0 520.0 1056.0 815.0 1448.0 1142.0 1345.0 927.0 1345.0 1030.0 920.0 1096.0 1119.0 1219.0 1841.0 1166.0 1147.0 1005.0 879.0 965.0 792.0 964.0 927.0 753.0 1034.0 916.0 196.0 469.0 877.0 166.0 1563.0 916.0 1007.0 965.0 964.0 631.0 777.0 649.0 917.0 1026.0 1548.0 993.0 1028.0 795.0 241.0 798.0 241.0 905.0 1477.0 393.0 961.0 555.0 1029.0 1010.0 1378.0 952.0 463.0 463.0 926.0 961.0 491.0 930.0 457.0 457.0 644.0 643.0 326.0 186.0 1219.0 241.0 1599.0 961.0 302.0 711.0 961.0 961.0 710.0 141.0 1504.0 1504.0))))
        (setf (JR.lexicalField this 'f_widthScale) (if (eq (JR.lexicalField this 'f_scale) 2) 1.2 1.0))))
  this)

    
(unless (fboundp 'jm_getFontBitmapGL_4) (cl-defgeneric jm_getFontBitmapGL_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getFontBitmapGL_4 ((this TrueTypeFontUtil) l_gl l_filename l_cellSize l_basicColor)
  (let (l_canvasStrings l_openGLCapabilities l_FONT_ATLAS_512 l_image l_FONT_ATLAS_1024 l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (JR.lexicalField this 'f_fontImage) (OpenGLESImage.jstatic_NULL_OPENGL_IMAGE))
                (progn
                (setf l_canvasStrings (CanvasStrings.jm_getInstance_0))
                (setf l_openGLCapabilities (OpenGLCapabilities.jm_getInstance_0))
                (if (and (jm_isTextureSizeValid_1 l_openGLCapabilities 1024) (eq (JR.lexicalField this 'f_scale) 2))
                    (progn
                    (setf l_FONT_ATLAS_1024 "/font_1024.png")
                    (setf l_image (Image.jm_createImageFromInputStream_1 (jm_getResourceAsStream_1 (ResourceUtil.jm_getInstance_0) l_FONT_ATLAS_1024)))
                    (jm_setName_1 l_image (slot-value l_canvasStrings 'f_FONT_ATLAS))
                    (setf (JR.lexicalField this 'f_fontImage) (jm_encapsulate_1 (JR.lexicalField this 'f_preResourceImageUtil) l_image)))
                    (if (jm_isTextureSizeValid_1 l_openGLCapabilities 512)
                    (progn
                    (setf l_FONT_ATLAS_512 "/font_512.png")
                    (setf l_image (Image.jm_createImageFromInputStream_1 (jm_getResourceAsStream_1 (ResourceUtil.jm_getInstance_0) l_FONT_ATLAS_512)))
                    (jm_setName_1 l_image (slot-value l_canvasStrings 'f_FONT_ATLAS))
                    (setf (JR.lexicalField this 'f_fontImage) (jm_encapsulate_1 (JR.lexicalField this 'f_preResourceImageUtil) l_image)))
                    (progn
                    (setf l_FONT_ATLAS_512 "/font_512.png")
                    (setf l_image (Image.jm_createImageFromInputStream_1 (jm_getResourceAsStream_1 (ResourceUtil.jm_getInstance_0) l_FONT_ATLAS_512)))
                    (jm_setName_1 l_image (slot-value l_canvasStrings 'f_FONT_ATLAS))
                    (setf (JR.lexicalField this 'f_fontImage) (jm_encapsulate_1 (JR.lexicalField this 'f_preResourceImageUtil) l_image)))))
                (cl-return-from jreturn (JR.lexicalField this 'f_fontImage)))
                (progn
                (cl-return-from jreturn (JR.lexicalField this 'f_fontImage))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_EXCEPTION) l_e)
            (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_saveFontAtlasAsFile_0) (cl-defgeneric jm_saveFontAtlasAsFile_0 (this)))
(cl-defmethod jm_saveFontAtlasAsFile_0 ((this TrueTypeFontUtil))
  (let (l_image l_imageLoader l_width l_height l_pixels l_imageData l_index l_row)
    (cl-block jreturn
        (setf l_image (jm_getFontBitmap_3 this nil (JR.lexicalField this 'f_cellSize) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
        (setf l_imageLoader (ImageLoader.jnew_0))
        (setf l_width (jm_getWidth_0 l_image))
        (setf l_height (jm_getHeight_0 l_image))
        (setf l_pixels (JR.tagArray "I" (JR.newArray 0 (JR.i32 (* l_width l_height)))))
        (jm_getRGB_7 l_image l_pixels 0 l_width 0 0 l_width l_height)
        (setf l_imageData (EclipseImageData.jnew_4 l_width l_height 32 (PaletteData.jnew_3 #xFF0000 #xFF00 #xFF)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length l_pixels))
                (cl-block jcontinue
            (setf (aref l_pixels l_index) (logand (aref l_pixels l_index) #xFFFFFF)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (progn
            (setf l_row 0)
            (cl-block jbreak (while (< l_row l_height)
                (cl-block jcontinue
            (jm_setPixels_5 l_imageData 0 l_row l_width l_pixels (JR.i32 (* l_row l_width))))
                (setf l_row (JR.i32 (+ l_row 1))))))
        (setf (slot-value l_imageData 'f_transparentPixel) (jm_getPixel_2 l_imageData 0 0))
        (setf (slot-value l_imageLoader 'f_data) (vector l_imageData))
        (jm_save_2 l_imageLoader (JR.concat (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD) (slot-value (CanvasStrings.jm_getInstance_0) 'f_FONT_ATLAS)) (SWT.jstatic_IMAGE_PNG)))))

    
(unless (fboundp 'jm_getFontBitmap_3) (cl-defgeneric jm_getFontBitmap_3 (this p1 p2 p3)))
(cl-defmethod jm_getFontBitmap_3 ((this TrueTypeFontUtil) l_filename l_cellSize l_basicColor)
  (let (l_cellsPerRow2 l_cellsPerRow3 l_cellsPerRow4 l_cellsPerRow5 l_cellsPerRow6 l_cellsPerRow7 l_image l_graphics l_biggestHeight l_bounds l_x l_y l_index)
    (cl-block jreturn
        (setf l_cellsPerRow2 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 2)))
        (setf l_cellsPerRow3 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 3)))
        (setf l_cellsPerRow4 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 4)))
        (setf l_cellsPerRow5 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 5)))
        (setf l_cellsPerRow6 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 6)))
        (setf l_cellsPerRow7 (JR.i32 (* (JR.lexicalField this 'f_CELLS_PER_ROW) 7)))
        (setf l_image (Image.jm_createImageWH_2 (JR.lexicalField this 'f_textureSize) (JR.lexicalField this 'f_textureSize)))
        (setf l_graphics (jm_getGraphics_0 l_image))
        (jm_setColor_1 l_graphics (jm_intValue_0 l_basicColor))
        (setf l_biggestHeight 0)
        (setf l_bounds (Rectangle.jnew_3 (jm_createXY_2 (PointFactory.jm_getInstance_0) 0 0) l_cellSize l_cellSize))
        (setf l_x 0)
        (setf l_y 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_size))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_characterArray) 0) (jm_charAt_1 (JR.lexicalField this 'f_pattern) l_index))
            (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (jm_getMaxX_0 l_bounds))
            (if (> (JR.i32 (- (jm_getMaxY_0 l_bounds) (jm_getX_0 (jm_getPoint_0 l_bounds)))) l_biggestHeight)
                (progn
                (setf l_biggestHeight (JR.i32 (- (jm_getMaxY_0 l_bounds) (jm_getX_0 (jm_getPoint_0 l_bounds)))))))
            (setf l_x (JR.i32 (* (JR.rem l_index (JR.lexicalField this 'f_CELLS_PER_ROW)) l_cellSize)))
            (setf l_x (JR.i32 (+ l_x (ash l_cellSize (- (logand 1 31))))))
            (setf l_x (JR.i32 (- l_x (ash (aref (JR.lexicalField this 'f__characterWidth) l_index) (- (logand 1 31))))))
            (setf l_y (JR.i32 (- (ash l_cellSize (- (logand 1 31))))))
            (if (>= l_index (JR.lexicalField this 'f_CELLS_PER_ROW))
                (progn
                (setf l_y (JR.i32 (+ l_y l_cellSize)))))
            (if (>= l_index l_cellsPerRow2)
                (progn
                (setf l_y (JR.i32 (+ l_y l_cellSize)))))
            (if (>= l_index l_cellsPerRow3)
                (progn
                (setf l_y (JR.i32 (+ l_y l_cellSize)))))
            (if (>= l_index l_cellsPerRow4)
                (progn
                (setf l_y (JR.i32 (+ l_y l_cellSize)))))
            (if (>= l_index l_cellsPerRow5)
                (progn
                (setf l_y (JR.i32 (+ l_y l_cellSize)))))
            (if (>= l_index l_cellsPerRow6)
                (progn
                (setf l_y (JR.i32 (+ l_y l_cellSize)))))
            (if (>= l_index l_cellsPerRow7)
                (progn
                (setf l_y (JR.i32 (+ l_y l_cellSize)))))
            (setf l_y (JR.i32 (+ l_y l_cellSize)))
            (setf l_y (JR.i32 (- l_y (ash l_cellSize (- (logand 2 31))))))
            (jm_drawChar_4 l_graphics (aref (JR.lexicalField this 'f_characterArray) 0) l_x l_y 0))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_image))))

    
(unless (fboundp 'jm_getFontWidths_2) (cl-defgeneric jm_getFontWidths_2 (this p1 p2)))
(cl-defmethod jm_getFontWidths_2 ((this TrueTypeFontUtil) l_filename l_fontSize)
  (let (l_commonStrings l_shortPatternIndex l_w l_index)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (JR.lexicalField this 'f_size))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_characterArray) 0) (jm_charAt_1 (JR.lexicalField this 'f_pattern) l_index))
            (if (eq (aref (JR.lexicalField this 'f_characterArray) 0) 32)
                (progn
                (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.idiv l_fontSize 4)))
                (progn
                (setf l_shortPatternIndex (jm_indexOf_1 (JR.lexicalField this 'f_shortPattern) (aref (JR.lexicalField this 'f_characterArray) 0)))
                (setf l_w (JR.i32 (+ (JR.i32 (/ (aref (JR.lexicalField this 'f_widthFloatArray) l_shortPatternIndex) 75.0)) 19)))
                (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) l_w)
                (if (or (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?\.) (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?1))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (+ (aref (JR.lexicalField this 'f__characterWidth) l_index) 4)))))
                (if (and (>= (aref (JR.lexicalField this 'f_characterArray) 0) ?a) (< (aref (JR.lexicalField this 'f_characterArray) 0) ?k))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (aref (JR.lexicalField this 'f__characterWidth) l_index) 2)))))
                (if (and (>= (aref (JR.lexicalField this 'f_characterArray) 0) ?k) (< (aref (JR.lexicalField this 'f_characterArray) 0) ?v))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (aref (JR.lexicalField this 'f__characterWidth) l_index) 4)))))
                (if (and (>= (aref (JR.lexicalField this 'f_characterArray) 0) ?v) (< (aref (JR.lexicalField this 'f_characterArray) 0) ?z))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (aref (JR.lexicalField this 'f__characterWidth) l_index) 8)))))
                (if (eq (aref (JR.lexicalField this 'f_characterArray) 0) ?D)
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (aref (JR.lexicalField this 'f__characterWidth) l_index) 4)))))
                (if (and (>= (aref (JR.lexicalField this 'f_characterArray) 0) ?A) (<= (aref (JR.lexicalField this 'f_characterArray) 0) ?Z))
                    (progn
                    (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (- (aref (JR.lexicalField this 'f__characterWidth) l_index) 2)))))))
            (setf (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.i32 (* (aref (JR.lexicalField this 'f__characterWidth) l_index) (JR.lexicalField this 'f_widthScale)))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (JR.lexicalField this 'f__characterWidth)))))
(JR.inheritStatics "TrueTypeFontUtil" "TrueTypeFontUtilBase")


(JR.classPackage "TrueTypeFontUtil" "org.allbinary.emulator.device")

