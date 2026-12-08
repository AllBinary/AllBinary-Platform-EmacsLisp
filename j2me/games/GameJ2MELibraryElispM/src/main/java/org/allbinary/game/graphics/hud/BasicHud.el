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
;;;; package org.allbinary.game.graphics.hud

(defclass BasicHud (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_canvasStrings :initform nil)
   (f_basicSetColorUtil :initform nil)
   (f_displayInfo :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_location :initform 0)
   (f_direction :initform 0)
   (f_bufferZone :initform 0)
   (f_bufferZoneY :initform 0)
   (f_hudGraphicsPosition :initform nil)
   (f_x :initform 0)
   (f_y :initform 0)
   (f_basicColor :initform nil)
   (f_color :initform 0)
   (f_updateMaxWidth :initform 0)
   (f_updateMaxHeight :initform 0)
   (f_offsetY :initform 0)))

(JR.registerInterfaces (quote BasicHud) (quote (UpdateMyFontInterface )))

    
(defun BasicHud.jnew_4 (l_location l_direction l_bufferZone l_basicColor)
  (let ((this (make-instance 'BasicHud)))
    (BasicHud.jinit_4 this l_location l_direction l_bufferZone l_basicColor)
    this))

(defun BasicHud.jinit_4 (this l_location l_direction l_bufferZone l_basicColor)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_canvasStrings) (CanvasStrings.jm_getInstance_0))
    (setf (slot-value this 'f_basicSetColorUtil) (BasicColorSetUtil.jm_getInstance_0))
    (setf (slot-value this 'f_displayInfo) (DisplayInfoSingleton.jm_getInstance_0))
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    
    
    
    
    (setf (slot-value this 'f_hudGraphicsPosition) (HudGraphicsPosition.jstatic_NULL_HUD_GRAPHICS_POSITION))
    
    
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setLocation_1 this l_location)
        (jm_setDirection_1 this l_direction)
        (jm_setBufferZone_1 this l_bufferZone)
        (jm_onDisplayChangeEvent_1 this (slot-value (DisplayInfoSingleton.jm_getInstance_0) 'f_displayChangeEvent))
        (jm_setBasicColorP_1 this l_basicColor)
        (setf (JR.lexicalField this 'f_color) (jm_intValue_0 l_basicColor))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this BasicHud) l_graphics)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_hudGraphicsPosition) (jm_getHudGraphicsPositionWH_4 this (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfo)) (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfo)) (JR.lexicalField this 'f_updateMaxWidth) (JR.lexicalField this 'f_updateMaxHeight)))
            (setf (JR.lexicalField this 'f_x) (jm_getX_0 (jm_getPoint_0 (JR.lexicalField this 'f_hudGraphicsPosition))))
            (jm_setY_1 this (jm_getY_0 (jm_getPoint_0 (JR.lexicalField this 'f_hudGraphicsPosition))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_ON_DISPLAY_CHANGE_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_getLocation_0) (cl-defgeneric jm_getLocation_0 (this)))
(cl-defmethod jm_getLocation_0 ((this BasicHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_location)))))

    
(unless (fboundp 'jm_getDirection_0) (cl-defgeneric jm_getDirection_0 (this)))
(cl-defmethod jm_getDirection_0 ((this BasicHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_direction)))))

    
(unless (fboundp 'jm_getHudGraphicsPositionWH_4) (cl-defgeneric jm_getHudGraphicsPositionWH_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_getHudGraphicsPositionWH_4 ((this BasicHud) l_width l_height l_maxWidth l_maxHeight)
  (let (l_x l_y l_anchor l_basicHudFactory)
    (cl-block jreturn
        (setf l_x 0)
        (setf l_y 0)
        (setf l_anchor 0)
        (setf l_basicHudFactory (BasicHudFactory.jm_getInstance_0))
        (if (= (slot-value l_basicHudFactory 'f_BOTTOMLEFT) (jm_getLocation_0 this))
            (progn
            (setf l_x (JR.i32 (+ (JR.lexicalField this 'f_bufferZone) 2)))
            (setf l_y (JR.i32 (- (JR.i32 (- l_height l_maxHeight)) (JR.lexicalField this 'f_bufferZone))))
            (setf l_anchor (logand (Graphics.jstatic_BOTTOM) (Graphics.jstatic_LEFT))))
            (if (= (slot-value l_basicHudFactory 'f_BOTTOMRIGHT) (jm_getLocation_0 this))
            (progn
            (setf l_x (JR.i32 (- l_width l_maxWidth)))
            (setf l_y (JR.i32 (- (JR.i32 (- l_height l_maxHeight)) (JR.lexicalField this 'f_bufferZone))))
            (setf l_anchor (logand (Graphics.jstatic_BOTTOM) (Graphics.jstatic_RIGHT))))
            (if (= (slot-value l_basicHudFactory 'f_TOPLEFT) (jm_getLocation_0 this))
            (progn
            (setf l_x (JR.i32 (+ (JR.lexicalField this 'f_bufferZone) 2)))
            (setf l_y (JR.lexicalField this 'f_bufferZoneY))
            (setf l_anchor (Anchor.jstatic_TOP_LEFT)))
            (if (= (slot-value l_basicHudFactory 'f_TOPRIGHT) (jm_getLocation_0 this))
            (progn
            (setf l_x (JR.i32 (- l_width l_maxWidth)))
            (setf l_y (JR.lexicalField this 'f_bufferZoneY))
            (setf l_anchor (logand (Graphics.jstatic_TOP) (Graphics.jstatic_RIGHT))))
            (if (= (slot-value l_basicHudFactory 'f_TOPCENTER) (jm_getLocation_0 this))
            (progn
            (setf l_x (JR.idiv (JR.i32 (- l_width l_maxWidth)) 2))
            (setf l_y (JR.lexicalField this 'f_bufferZoneY))
            (setf l_anchor (logand (Graphics.jstatic_TOP) (Graphics.jstatic_HCENTER))))
            (if (= (slot-value l_basicHudFactory 'f_BOTTOMCENTER) (jm_getLocation_0 this))
            (progn
            (setf l_x (JR.idiv (JR.i32 (- l_width l_maxWidth)) 2))
            (setf l_y (JR.i32 (- (JR.i32 (- l_height l_maxHeight)) (JR.lexicalField this 'f_bufferZone))))
            (setf l_anchor (logand (Graphics.jstatic_BOTTOM) (Graphics.jstatic_HCENTER))))
            (if (= (slot-value l_basicHudFactory 'f_ABSOLUTE) (jm_getLocation_0 this))
            (progn
            (setf l_x l_maxHeight)
            (setf l_y l_maxWidth)
            (setf l_anchor 0)))))))))
        (cl-return-from jreturn (HudGraphicsPosition.jnew_2 (jm_getPoint_2 this l_x l_y) l_anchor)))))

    
(unless (fboundp 'jm_onEvent_1) (cl-defgeneric jm_onEvent_1 (this p1)))
(cl-defmethod jm_onEvent_1 ((this BasicHud) l_eventObject)
  (let ()
    (cl-block jreturn
        (ForcedLogUtil.jm_log_2 (slot-value (EventStrings.jm_getInstance_0) 'f_PERFORMANCE_MESSAGE) this))))

    
(unless (fboundp 'jm_onDisplayChangeEvent_1) (cl-defgeneric jm_onDisplayChangeEvent_1 (this p1)))
(cl-defmethod jm_onDisplayChangeEvent_1 ((this BasicHud) l_displayChangeEvent)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor)))))

    
(unless (fboundp 'jm_getPoint_2) (cl-defgeneric jm_getPoint_2 (this p1 p2)))
(cl-defmethod jm_getPoint_2 ((this BasicHud) l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createXY_2 (PointFactory.jm_getInstance_0) l_x l_y)))))

    
(unless (fboundp 'jm_getBufferZone_0) (cl-defgeneric jm_getBufferZone_0 (this)))
(cl-defmethod jm_getBufferZone_0 ((this BasicHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_bufferZone)))))

    
(unless (fboundp 'jm_setBufferZone_1) (cl-defgeneric jm_setBufferZone_1 (this p1)))
(cl-defmethod jm_setBufferZone_1 ((this BasicHud) l_bufferZone)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_bufferZone) l_bufferZone)
        (if (J2MEUtil.jm_isHTML_0)
            (progn
            (setf (JR.lexicalField this 'f_bufferZoneY) (JR.lexicalField this 'f_bufferZone)))
            (progn
            (setf (JR.lexicalField this 'f_bufferZoneY) (JR.i32 (+ (JR.lexicalField this 'f_bufferZone) 5))))))))

    
(unless (fboundp 'jm_setLocation_1) (cl-defgeneric jm_setLocation_1 (this p1)))
(cl-defmethod jm_setLocation_1 ((this BasicHud) l_location)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_location) l_location))))

    
(unless (fboundp 'jm_setDirection_1) (cl-defgeneric jm_setDirection_1 (this p1)))
(cl-defmethod jm_setDirection_1 ((this BasicHud) l_direction)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_direction) l_direction))))

    
(unless (fboundp 'jm_getHudGraphicsPosition_0) (cl-defgeneric jm_getHudGraphicsPosition_0 (this)))
(cl-defmethod jm_getHudGraphicsPosition_0 ((this BasicHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_hudGraphicsPosition)))))

    
(unless (fboundp 'jm_getColor_0) (cl-defgeneric jm_getColor_0 (this)))
(cl-defmethod jm_getColor_0 ((this BasicHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_color)))))

    
(unless (fboundp 'jm_getX_0) (cl-defgeneric jm_getX_0 (this)))
(cl-defmethod jm_getX_0 ((this BasicHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_x)))))

    
(unless (fboundp 'jm_setX_1) (cl-defgeneric jm_setX_1 (this p1)))
(cl-defmethod jm_setX_1 ((this BasicHud) l_x)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_x) l_x))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this BasicHud) l_basicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this BasicHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))

    
(unless (fboundp 'jm_setY_1) (cl-defgeneric jm_setY_1 (this p1)))
(cl-defmethod jm_setY_1 ((this BasicHud) l_y)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_y) l_y))))

    
(unless (fboundp 'jm_getY_0) (cl-defgeneric jm_getY_0 (this)))
(cl-defmethod jm_getY_0 ((this BasicHud))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_y)))))

    
(unless (fboundp 'jm_paintSSO_4) (cl-defgeneric jm_paintSSO_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintSSO_4 ((this BasicHud) l_graphics l_string l_string2 l_offset)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this))
        (jm_drawString_4 l_graphics l_string (JR.lexicalField this 'f_x) (jm_getY_0 this) (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition)))
        (jm_drawString_4 l_graphics l_string2 (JR.i32 (+ (JR.lexicalField this 'f_x) l_offset)) (jm_getY_0 this) (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition))))))

    
(unless (fboundp 'jm_paintSSOO_5) (cl-defgeneric jm_paintSSOO_5 (this p1 p2 p3 p4 p5)))
(cl-defmethod jm_paintSSOO_5 ((this BasicHud) l_graphics l_string l_string2 l_offset l_offset2)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setColor_1 l_graphics (jm_getColor_0 this))
        (jm_drawString_4 l_graphics l_string (JR.i32 (+ (JR.lexicalField this 'f_x) l_offset)) (jm_getY_0 this) (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition)))
        (jm_drawString_4 l_graphics l_string2 (JR.i32 (+ (JR.lexicalField this 'f_x) l_offset2)) (jm_getY_0 this) (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition))))))

    
(unless (fboundp 'jm_paintDXY_9) (cl-defgeneric jm_paintDXY_9 (this p1 p2 p3 p4 p5 p6 p7 p8 p9)))
(cl-defmethod jm_paintDXY_9 ((this BasicHud) l_graphics l_charArray l_offset l_len l_charArray2 l_offset2 l_len2 l_xOffset l_xOffset2)
  (let (l_y)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this))
        (setf l_y (jm_getY_0 this))
        (jm_drawChars_6 l_graphics l_charArray l_offset l_len (JR.i32 (+ (JR.lexicalField this 'f_x) l_xOffset)) l_y (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition)))
        (jm_drawChars_6 l_graphics l_charArray2 l_offset2 l_len2 (JR.i32 (+ (JR.lexicalField this 'f_x) l_xOffset2)) l_y (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition))))))

    
(unless (fboundp 'jm_paintDX_8) (cl-defgeneric jm_paintDX_8 (this p1 p2 p3 p4 p5 p6 p7 p8)))
(cl-defmethod jm_paintDX_8 ((this BasicHud) l_graphics l_charArray l_offset l_len l_charArray2 l_offset2 l_len2 l_xOffset)
  (let (l_y)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this))
        (setf l_y (jm_getY_0 this))
        (jm_drawChars_6 l_graphics l_charArray l_offset l_len (JR.lexicalField this 'f_x) l_y (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition)))
        (jm_drawChars_6 l_graphics l_charArray2 l_offset2 l_len2 (JR.i32 (+ (JR.lexicalField this 'f_x) l_xOffset)) l_y (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition))))))

    
(unless (fboundp 'jm_paintOffsetAndLength_4) (cl-defgeneric jm_paintOffsetAndLength_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintOffsetAndLength_4 ((this BasicHud) l_graphics l_charArray l_offset l_len)
  (let (l_y)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this))
        (setf l_y (jm_getY_0 this))
        (jm_drawChars_6 l_graphics l_charArray l_offset l_len (JR.lexicalField this 'f_x) l_y (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition))))))

    
(unless (fboundp 'jm_paintString_2) (cl-defgeneric jm_paintString_2 (this p1 p2)))
(cl-defmethod jm_paintString_2 ((this BasicHud) l_graphics l_string)
  (let (l_y)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (jm_getBasicColorP_0 this))
        (setf l_y (JR.i32 (+ (jm_getY_0 this) (JR.lexicalField this 'f_offsetY))))
        (jm_drawString_4 l_graphics l_string (JR.lexicalField this 'f_x) l_y (jm_getAnchor_0 (JR.lexicalField this 'f_hudGraphicsPosition))))))
(JR.inheritStatics "BasicHud" "UpdateMyFontInterface")


(JR.classPackage "BasicHud" "org.allbinary.game.graphics.hud")

